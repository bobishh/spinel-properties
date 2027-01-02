
def run_request(f)
  x = f[1].to_f
  y = f[2].to_f
  n = f[3].to_i
  case f[0]
  when "math_sin"
    [Math.sin(x),Math.cos(x)]
  when "math_inv"
    [Math.asin(x),Math.acos(x)]
  when "math_tanh"
    [Math.tanh(x),Math.atanh(x)]
  when "math_hyper"
    [Math.cosh(x),Math.sinh(x)]
  when "math_ihyp"
    [Math.asinh(x),Math.acosh(x)]
  when "math_error"
    [Math.erf(x),Math.erfc(x)]
  when "math_gamma"
    Math.gamma(x)
  when "math_lgamma"
    Math.lgamma(x)
  when "math_tan"
    [Math.tan(x),Math.atan(x)]
  end

end
