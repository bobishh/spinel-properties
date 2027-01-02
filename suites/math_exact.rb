
def run_request(f)
  x = f[1].to_f
  y = f[2].to_f
  n = f[3].to_i
  case f[0]
  when "math_scale"
    a,b=Math.frexp(x)
    [a,b,Math.ldexp(a,b),Math.ldexp(x,n)]
  when "math_root"
    Math.sqrt(x)
  when "math_cube"
    Math.cbrt(x)
  when "math_polar"
    Math.atan2(x,y)
  when "math_diag"
    Math.hypot(x,y)
  when "math_exp"
    Math.exp(x)
  when "math_binary"
    Math.log2(x)
  when "math_base"
    Math.log(x,y)
  when "math_decimal"
    Math.log10(x)
  end

end
