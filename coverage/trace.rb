# Record the CRuby methods observed inside a worker. Never inject tracing
# into the comparison itself, where it could change reflection or timing.
require "set"
require "stringio"
require "strscan"
require "date"
require "json"

module ProbeTrace
  OWNERS = {}
  TARGETS = %w[Array Hash Enumerable Enumerator Enumerator::Lazy Enumerator::ArithmeticSequence Enumerator::Product Range Set
    String Symbol Encoding MatchData Regexp StringScanner Integer Float Rational Complex Numeric Math
    Comparable Time Date DateTime File FileTest Dir IO StringIO Random JSON
    Struct Data Exception StandardError NoMethodError KeyError StopIteration
    Object BasicObject Kernel Class Module Method UnboundMethod Proc Binding
    NilClass TrueClass FalseClass Fiber Thread Thread::Queue
    Enumerator::Yielder FrozenError LocalJumpError NameError NoMatchingPatternKeyError Random::Base UncaughtThrowError]
  TARGETS.each do |name|
    k = Object.const_get(name)
    OWNERS[k] = name + "#"
    OWNERS[k.singleton_class] = name + "."
  end

  INVENTORY = OWNERS.flat_map do |owner, prefix|
    owner.public_instance_methods(false).map { |m| prefix + m.to_s }
  end.sort.freeze

  def self.resolve(target)
    return if target.start_with?("Ruby::")
    type, separator, name = target.split(/([.#])/, 2)
    owner = Object.const_get(type)
    owner = owner.singleton_class if separator == "."
    prefix = OWNERS[owner.public_instance_method(name).owner]
    prefix + name if prefix && INVENTORY.include?(prefix + name)
  rescue NameError
    nil
  end

  HELPERS = %w[decode_string tagged decode_tree value_field decode_value decode_list
               string_value string_fields result_value encoded_result].freeze
  PRINT = %w[p puts print printf].freeze

  # An alias can be defined on a different owner from its implementation.
  # Lazy#force, for example, emits a call to Enumerable#to_a.
  def self.call_prefix(event)
    return OWNERS[event.defined_class] if event.callee_id == event.method_id
    method = Kernel.instance_method(:method).bind_call(event.self, event.callee_id)
    OWNERS[method.owner] if method.original_name == event.method_id
  rescue NameError, TypeError
    nil
  end

  # Inline input preparation in legacy workers shares lines with probe calls.
  def self.input_call?(key, site, line, inline)
    return true if key == "String#===" && line.match?(/\bwhen\s+["']/)
    return true if inline && %w[String#== String#force_encoding Array#[]].include?(key)
    return true if site.base_label == "decode_time" && !key.start_with?("Time.")
    if line.match?(/\[(?:f|fields)\[\d+\]\]\.pack\("H\*"\)/)
      return true if %w[Array#pack String#force_encoding Array#[]].include?(key)
    end
    line.include?(".split(") && line.include?(".map") && %w[Array#map String#to_i].include?(key)
  end

  def self.collect(source)
    lines = File.readlines(source)
    loop_line = lines.index { |l| l.start_with?("STDIN.each_line") } + 1
    # The legacy text worker runs some probes directly in the read loop.
    inline = File.basename(source) == "text.rb"
    state = File.basename(source) == "state.rb"
    methods = lines.filter_map { |l| l[/^\s*def\s+(?:self\.)?([^ (\n]+)/, 1] }.to_set
    calls, nested, exceptions = Array.new(3) { Hash.new(0) }
    receivers = Hash.new { |h, k| h[k] = Hash.new(0) }
    fields = {}.compare_by_identity
    samples = 0
    point = TracePoint.new(:b_call, :call, :c_call, :raise) do |event|
      if event.event == :b_call
        samples += 1 if event.path == source && event.lineno == loop_line
        next
      end
      next if samples.zero?
      if event.event == :call && event.path == source && %i[run_request stdlib_probe].include?(event.method_id)
        args = event.binding.local_variable_get(event.parameters.first.last)
        fields.clear
        fields[args] = true
        args.each { |arg| fields[arg] = true }
        next
      end
      unless event.event == :raise
        next if event.path == source && HELPERS.include?(event.method_id.to_s)
        next unless event.callee_id
        prefix = call_prefix(event)
        next unless prefix
        next if event.defined_class == Object && event.path == source && event.event == :call
        next if event.defined_class == Kernel && PRINT.include?(event.callee_id.to_s)
        next if fields.key?(event.self) && %i[[] == === to_i to_f split to_sym].include?(event.callee_id)
      end

      # :call points into the callee, including <internal:...> and gems.
      # :c_call already starts at the caller. Keep library descendants separate.
      stack = caller_locations(event.event == :call ? 2 : 1)
      site = stack.find do |loc|
        loc.path == source && (methods.include?(loc.base_label) || loc.base_label.start_with?("<top"))
      end
      next unless site
      next if stack.any? do |loc|
        loc.path == source && (HELPERS.include?(loc.base_label) ||
          (loc.label.start_with?("Kernel#") && PRINT.include?(loc.base_label)))
      end
      line = lines[site.lineno - 1]
      next if state && line.match?(/^\s*(?:reply =|trace <<|trace\.join|steps\.each)/)
      next if inline && line.match?(/^\s*(?:encoding = fields|op = fields|arg = \[fields|offset = fields|numbers = text\.split)/)
      if site.lineno >= loop_line
        next unless inline && site.lineno > loop_line
        next if line.match?(/^  (?:fields =|kind =|source =|text =|if fields.length)/)
      end
      if event.event == :raise
        exceptions[event.raised_exception.class.name.to_s] += 1
        next
      end
      key = prefix + event.callee_id.to_s
      next if input_call?(key, site, line, inline)
      if site == stack.first
        calls[key] += 1
        receiver = event.self
        type = Module === receiver ? receiver.name : Kernel.instance_method(:class).bind_call(receiver).name
        receivers[key][type] += 1 if type
      else
        nested[key] += 1
      end
    end
    point.enable { load source }
    {calls:, nested:, exceptions:, samples:, receivers:}
  end
end

if $PROGRAM_NAME == __FILE__
  if ARGV.first == "--inventory"
    puts ProbeTrace::INVENTORY
  else
    source = File.expand_path(ARGV.shift)
    output = ARGV.shift
    $0 = source
    # Optimized literal operations (e.g. [a, b].pack("w*")) can omit call events.
    RubyVM::InstructionSequence.compile_option = {specialized_instruction: false}
    File.write(output, JSON.generate(ProbeTrace.collect(source)))
  end
end
