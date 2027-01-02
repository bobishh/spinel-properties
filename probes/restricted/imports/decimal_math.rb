# targets: BigMath.E BigMath.PI BigMath.acos BigMath.acosh BigMath.asin BigMath.asinh BigMath.atan BigMath.atan2 BigMath.atanh BigMath.cbrt BigMath.cos BigMath.cosh BigMath.erf BigMath.erfc BigMath.expm1 BigMath.frexp BigMath.gamma BigMath.hypot BigMath.ldexp BigMath.lgamma BigMath.log10 BigMath.log1p BigMath.log2 BigMath.sin BigMath.sinh BigMath.sqrt BigMath.tan BigMath.tanh
require "rubygems"
require "bigdecimal/math"
x = BigDecimal("0.5")
n = 12
p [:constants, BigMath.PI(n), BigMath.E(n)]
p [:roots, BigMath.sqrt(9, n), BigMath.cbrt(8, n), BigMath.hypot(3, 4, n)]
p [:angles, BigMath.sin(x, n), BigMath.cos(x, n), BigMath.tan(x, n)]
p [:inverse, BigMath.asin(x, n), BigMath.acos(x, n), BigMath.atan(x, n), BigMath.atan2(1, -1, n)]
p [:hyperbolic, BigMath.sinh(x, n), BigMath.cosh(x, n), BigMath.tanh(x, n)]
p [:hyperbolic_inverse, BigMath.asinh(x, n), BigMath.acosh(2, n), BigMath.atanh(x, n)]
p [:logs, BigMath.log2(8, n), BigMath.log10(100, n), BigMath.log1p(x, n), BigMath.expm1(x, n)]
p [:complement, BigMath.erf(x, n), BigMath.erfc(x, n)]
p [:gamma, BigMath.gamma(5, n), BigMath.lgamma(5, n)]
part, exponent = BigMath.frexp(BigDecimal("125.5"))
p [:round_trip, part, exponent, BigMath.ldexp(part, exponent)]
begin
  BigMath.atanh(2, n)
rescue Math::DomainError => e
  p [:domain, e.class]
end
