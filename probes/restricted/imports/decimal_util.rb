# targets: BigDecimal#to_d BigDecimal#to_digits Complex#to_d Float#to_d Integer#to_d NilClass#to_d Rational#to_d String#to_d
require "rubygems"
require "bigdecimal/util"
decimal = BigDecimal("1.0625")
p [:identity, decimal.to_d.equal?(decimal), decimal.to_digits]
p [:numbers, 4.to_d, 1.25.to_d, Rational(1, 3).to_d(6), Complex(2, 0).to_d]
p [:text, "4.5 units".to_d, nil.to_d]
begin
  Complex(1, 2).to_d
rescue ArgumentError => e
  p [:imaginary, e.class]
end
