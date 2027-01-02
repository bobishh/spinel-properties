# targets: BigDecimal#< BigDecimal#<= BigDecimal#<=> BigDecimal#== BigDecimal#=== BigDecimal#> BigDecimal#>= BigDecimal#eql? BigDecimal#hash BigDecimal#clone BigDecimal#coerce BigDecimal#dup
require "bigdecimal"
x = BigDecimal("2.50")
["-2", "2.5", "3.0", "NaN"].each do |s|
  y = BigDecimal(s)
  p [:order, s, x < y, x <= y, x <=> y, x == y, x === y, x > y, x >= y, x.eql?(y)]
  p [:hash, x.hash == y.hash] if x.eql?(y)
end
p [:copy, x.dup.equal?(x), x.clone.equal?(x), x.coerce(3)]
begin
  p [:invalid, x.coerce(nil)]
rescue TypeError => e
  p [:invalid, e.class]
end
