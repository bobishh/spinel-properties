# targets: BigDecimal#% BigDecimal#* BigDecimal#** BigDecimal#+ BigDecimal#+@ BigDecimal#- BigDecimal#-@ BigDecimal#/ BigDecimal#add BigDecimal#div BigDecimal#divmod BigDecimal#modulo BigDecimal#mult BigDecimal#power BigDecimal#quo BigDecimal#remainder BigDecimal#sqrt BigDecimal#sub
require "bigdecimal"
x = BigDecimal("-12.75")
y = BigDecimal("2.5")
p [:unary, +x, -x, x ** 2, y.power(3, 2)]
p [:arithmetic, x + y, x - y, x * y, x / y, x.quo(y)]
p [:round, x.add(y, 3), x.sub(y, 3), x.mult(y, 3)]
p [:divide, x.div(y), x.divmod(y), x % y, x.modulo(y), x.remainder(y)]
p [:root, BigDecimal("2.25").sqrt(5)]
begin
  p [:negative_root, x.sqrt(5)]
rescue FloatDomainError => e
  p [:negative_root, e.class]
end
begin
  p [:zero, x % 0]
rescue ZeroDivisionError => e
  p [:zero, e.class]
end
