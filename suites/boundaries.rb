def nullable_call(op, missing, n, lo, hi)
  x = missing ? nil : n
  y = missing ? nil : n + 0.5
  log = []
  result = begin
    case op
    when "clamp" then x.clamp((log << :arg; lo..hi))
    when "safe" then x&.clamp((log << :arg; lo..hi))
    when "float" then y.clamp((log << :arg; lo..hi))
    when "mask" then x.anybits?((log << :arg; lo))
    when "raise" then x.clamp((log << :arg; raise "argument"; lo..hi))
    when "write" then x.clamp((log << :arg; x = hi; lo..hi))
    end
  rescue StandardError => e
    e.class.name.to_sym
  end
  [result, log]
end

def radix(op, n, base)
  value = op == "nil" ? nil : n
  boxed = [n, "x"][n == 0 ? 1 : 0]
  log = []
  result = begin
    case op
    when "direct" then n.inspect((log << :base; base))
    when "boxed" then boxed.inspect((log << :base; base))
    when "nil" then value.inspect((log << :base; base))
    when "bad" then n.inspect((log << :base; nil))
    when "two" then n.inspect((log << :base; base), (log << :extra; n))
    end
  rescue StandardError => e
    e.class.name.to_sym
  end
  [result, log]
end

def compare_limit(op, n, real, imag)
  z = Complex(real, imag)
  x = n < 0 ? nil : n
  case op
  when "lt" then n < z
  when "le" then n <= z
  when "gt" then (n + 0.5) > z
  when "ge" then (n + 0.5) >= z
  when "nullable" then x < z
  when "upto" then n.upto(z) { |i| break i }
  when "downto" then n.downto(z) { |i| break i }
  end
end

def run_request(f)
  case f[0]
  when "nullable_call" then nullable_call(f[1], f[2] == "nil", f[3].to_i, f[4].to_i, f[5].to_i)
  when "radix" then radix(f[1], f[2].to_i, f[3].to_i)
  when "compare_limit" then compare_limit(f[1], f[2].to_i, f[3].to_i, f[4].to_i)
  when "hex_float" then [f[2]].pack("H*").force_encoding("UTF-8").to_f
  when "range_member"
    a = [f[2]].pack("H*")
    b = [f[3]].pack("H*")
    value = [f[4]].pack("H*")
    range = f[1] == "inclusive" ? (a..b) : (a...b)
    [range.include?(value), range.member?(value), range.cover?(value)]
  end
end
