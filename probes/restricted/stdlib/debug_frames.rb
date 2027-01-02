# targets: DEBUGGER__::FrameInfo#file_lines DEBUGGER__::GlobalVariablesHelper#safe_global_variables DEBUGGER__::Session#source DEBUGGER__::Session#width DEBUGGER__::Session.create_method_added_tracker DEBUGGER__::SourceRepository#add DEBUGGER__::SourceRepository#file_src DEBUGGER__::SourceRepository#get DEBUGGER__::SourceRepository#get_colored DEBUGGER__::SourceRepository#orig_src DEBUGGER__::ThreadClient#<< DEBUGGER__::ThreadClient#assemble_arguments DEBUGGER__::ThreadClient#check_bp_fulfillment_map DEBUGGER__::ThreadClient#class_method_map DEBUGGER__::ThreadClient#close DEBUGGER__::ThreadClient#collect_locals DEBUGGER__::ThreadClient#constant_name? DEBUGGER__::ThreadClient#current_frame DEBUGGER__::ThreadClient#deactivate DEBUGGER__::ThreadClient#debug_cmd DEBUGGER__::ThreadClient#debug_event DEBUGGER__::ThreadClient#debug_mode DEBUGGER__::ThreadClient#debug_suspend DEBUGGER__::ThreadClient#default_frame_formatter DEBUGGER__::ThreadClient#event! DEBUGGER__::ThreadClient#frame_str DEBUGGER__::ThreadClient#generate_info DEBUGGER__::ThreadClient#get_consts DEBUGGER__::ThreadClient#get_frame DEBUGGER__::ThreadClient#get_src DEBUGGER__::ThreadClient#id DEBUGGER__::ThreadClient#inspect DEBUGGER__::ThreadClient#iter_consts DEBUGGER__::ThreadClient#location DEBUGGER__::ThreadClient#management? DEBUGGER__::ThreadClient#mark_as_management DEBUGGER__::ThreadClient#name DEBUGGER__::ThreadClient#on_pause DEBUGGER__::ThreadClient#on_trap DEBUGGER__::ThreadClient#outline_method DEBUGGER__::ThreadClient#puts DEBUGGER__::ThreadClient#puts_variable_info DEBUGGER__::ThreadClient#recorder DEBUGGER__::ThreadClient#running? DEBUGGER__::ThreadClient#set_mode DEBUGGER__::ThreadClient#show_consts DEBUGGER__::ThreadClient#show_frame DEBUGGER__::ThreadClient#show_frames DEBUGGER__::ThreadClient#show_ivars DEBUGGER__::ThreadClient#show_locals DEBUGGER__::ThreadClient#show_src DEBUGGER__::ThreadClient#special_local_variables DEBUGGER__::ThreadClient#suspend DEBUGGER__::ThreadClient#thread DEBUGGER__::ThreadClient#to_s DEBUGGER__::ThreadClient#tp_allow_reentry DEBUGGER__::ThreadClient#truncate DEBUGGER__::ThreadClient#waiting?
require "debug/session"
raise "debugger already started" if defined?(DEBUGGER__::SESSION)
d = DEBUGGER__
session = d::Session.allocate
session.instance_variable_set(:@ui, Struct.new(:width).new(70))
session.instance_variable_set(:@sr, d::SourceRepository.new)
d.const_set(:SESSION, session)

module Example
  VALUE = 42
  @state = "local"

  def sample(name)
    name
  end
end
location = Struct.new(:lineno, :path, :absolute_path, :label).new(2, "sample.rb", nil, "example")
sequence = RubyVM::InstructionSequence.of(Example.instance_method(:sample))
repository = d::SourceRepository.new
p [repository.add(sequence, nil).last, repository.add(sequence, nil).last,
   repository.file_src(sequence).first.start_with?("# targets:"), repository.orig_src(sequence).class,
   repository.get(sequence).any? { |line| line.include?("module Example") },
   repository.get_colored(sequence).equal?(repository.get_colored(sequence))]
frame = d::FrameInfo.new(location, Example, nil, sequence, Example, 1)
frame._local_variables = {amount: 7}
frame.has_return_value = true
frame.return_value = 12
p [frame.file_lines.size > 2, frame.location_str]

events = Queue.new
commands = Queue.new
worker = Struct.new(:name, :backtrace).new("example", ["sample.rb:2"])
client = d::ThreadClient.new(4, events, commands, worker)
client.instance_variable_set(:@target_frames, [frame])
p [client.thread == worker, client.id, client.name, client.inspect, client.to_s, client.recorder,
   client.running?, client.waiting?, client.management?, client.check_bp_fulfillment_map]
p [client.current_frame == frame, client.get_frame(1), client.location.label, client.generate_info]
p [client.assemble_arguments([{name: "demo", value: 2}]), client.default_frame_formatter(frame), client.frame_str(0)]
p [client.truncate("0123456789", width: 7), client.truncate("#<Example:0x>", width: 8)]
p [client.constant_name?("::Example::VALUE"), client.constant_name?("invalid")]
p [client.safe_global_variables.include?(:$stdout), client.safe_global_variables.include?(:$SAFE)]
p [client.class_method_map([Example]), client.collect_locals(frame)]
outline = Struct.new(:entries) do
  def dump(name, items)
    entries << [name, items.sort]
  end
end.new([])
client.outline_method(outline, Example, Object.new.extend(Example))
p outline.entries
client.show_locals(nil)
client.show_ivars(nil)
client.show_consts(nil, only_self: true)
client.show_frame
client.show_frames(1)
p client.get_src(frame, max_lines: 1).take(2)
client.show_src(max_lines: 1, update_line: true)
client.event!(:sample, 7)
entry = events.pop(true)
p [entry[0] == client, entry[1], entry.drop(2), frame.show_line]
client << [:continue]
p [commands.pop(true), client.tp_allow_reentry { :ok }]
client.set_mode(:waiting)
client.debug_suspend(:sample)
client.mark_as_management
p [client.management?, client.waiting?, client.on_trap(:INT), client.on_pause]
client.deactivate
client.close
p commands.closed?
p [session.source(sequence).size > 2, session.width]
client.debug_cmd([:continue])
client.debug_event(:sample, [])
client.debug_mode(:running, :waiting)
client.puts("example")
client.puts_variable_info("sample", 7, nil)
client.suspend(:pause)
client.get_consts(nil, only_self: true) { |name, value| p [name, value] }
client.iter_consts(Example) { |name, value| p [name, value] }
client.special_local_variables(frame) { |name, value| p [name, value] }
tracker = d::Session.create_method_added_tracker(Example, :sample, :instance_method)
p tracker.enabled?
