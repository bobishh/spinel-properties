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
  compare_limit(f[1], f[2].to_i, f[3].to_i, f[4].to_i)
end
