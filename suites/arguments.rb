def positional(log, x = (log << :default; 42))
  [x, log]
end

def named(log, x: (log << :default; 42), **rest)
  [x, rest.keys, rest.values, log]
end

def target(a, *tail, x:, **rest)
  [a, tail, x, rest.keys, rest.values, yield(a + x)]
end

def forwarded(...)
  target(...)
end

def explicit(a, *tail, **kw, &block)
  target(a, *tail, **kw, &block)
end

class SplatSource
  def initialize(result, log)
    @result = result
    @log = log
  end

  def to_a
    @log << :to_a
    @result
  end
end

def trace(family, op, a, b, k)
  log = []
  case family
  when "optional_value"
    case op
    when "absent" then positional(log)
    when "nil" then positional(log, nil)
    when "false" then positional(log, false)
    when "given" then positional(log, (log << :given; a))
    end
  when "keyword_value"
    case op
    when "absent" then named(log)
    when "nil" then named(log, x: nil)
    when "false" then named(log, x: false)
    when "given" then named(log, x: (log << :given; a))
    when "rest" then named(log, b: b, x: a, last: k)
    end
  when "delegate_call"
    case op
    when "forward" then forwarded(a, b, x: k, y: b) { |n| n + b }
    when "explicit" then explicit(a, b, x: k, y: b) { |n| n + b }
    when "split" then target(a, *[b], **{x: k, y: b}) { |n| n + b }
    end
  when "splat_convert"
    raw = case op
          when "array" then [a, b]
          when "missing" then nil
          when "bad" then k
          end
    source = SplatSource.new(raw, log)
    result = begin
      args = [*source]
      [args.size, args.first.equal?(source), args.last.equal?(source) ? :source : args.last]
    rescue StandardError => e
      e.class.name.to_sym
    end
    [result, log]
  when "block_arity"
    begin
      case op
      when "lambda" then ->(x, y = b) { [x, y] }.call(a)
      when "proc" then proc { |x, y| [x, y] }.call([a, b])
      when "strict" then ->(x, y) { [x, y] }.call([a, b])
      end
    rescue ArgumentError
      [:arity]
    end
  end
end
