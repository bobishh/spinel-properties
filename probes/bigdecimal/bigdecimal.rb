# targets: Kernel.BigDecimal BigMath.exp BigMath.log
require "bigdecimal"
require "bigdecimal/math"
[0,1,2].each do |n|
  value=Kernel.BigDecimal(n)
  p BigMath.exp(value,12).round(6).to_s("F")
  begin
    p BigMath.log(value,12).round(6).to_s("F")
  rescue Math::DomainError,ArgumentError => e
    p e.class
  end
end
