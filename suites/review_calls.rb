class TraceRadix
  def initialize(base, log)
    @base = base
    @log = log
  end

  def to_int
    @log << :convert
    @base
  end
end

def call_effects(family, op, a, b, k, log)
  case family
  when "nullable_exit"
    x = k.even? ? nil : a
    case op
    when "safe" then x&.clamp((log << :lo; b), (log << :hi; b + 2))
    when "clamp" then x.clamp((log << :lo; b), (log << :hi; b + 2))
    when "divide" then x.clamp((a / (k % 2))..b)
    when "return" then x.clamp((return :early if k.even?; b..(b + 2)))
    end
  when "arity_exit"
    receiver = [a.to_s, [a]][k % 2]
    receiver.<<((log << :first; a), (log << :second; raise "argument" if op == "raise"; return :early if op == "return"; b))
  when "radix_conversion"
    base = [16, 2, 8, 36][k % 4]
    return a.inspect((log << :base; base)) if op == "direct"
    value = [a, a.to_s][op == "string" ? 1 : 0]
    value.inspect((log << :base; TraceRadix.new(op == "invalid" ? 1 : base, log)))
  end
rescue StandardError => e
  e.class.name.to_sym
ensure
  log << :ensure unless family == "radix_conversion"
end

def trace(family, op, a, b, k)
  log = []
  [call_effects(family, op, a, b, k, log), log]
end
