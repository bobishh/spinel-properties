
def run_request(f)
  a = f[1].to_i
  b = f[2].to_i
  n = f[3].to_i
  case f[0]
  when "int_pow"
    a.pow(n,b)
  when "int_quo"
    a.quo(b)
  when "int_divmod"
    [a.divmod(b),a.remainder(b)]
  when "int_fdiv"
    a.fdiv(b)
  when "int_precision"
    [a.round(n),a.floor(n),a.ceil(n),a.truncate(n)]
  when "int_huge_cmp"
    [a<=>a.to_f,a.to_f.to_i-a,a==a.to_f]
  when "int_exponent"
    (a%13-6)**n
  when "int_between"
    [a.between?(b,n),a.clamp(b,n)]
  when "int_rationalize"
    [a.rationalize(b),a.to_r]
  end

end
