# targets: BigDecimal#_decimal_shift BigDecimal#ceil BigDecimal#exponent BigDecimal#fix BigDecimal#floor BigDecimal#frac BigDecimal#n_significant_digits BigDecimal#precision BigDecimal#precision_scale BigDecimal#round BigDecimal#scale BigDecimal#to_f BigDecimal#to_i BigDecimal#to_int BigDecimal#to_r BigDecimal#truncate
require "bigdecimal"
["0", "-12.750", "0.0025", "1.25E3"].each do |s|
  x = BigDecimal(s)
  p [:precision, s, x.n_significant_digits, x.precision, x.precision_scale, x.scale, x.exponent]
  p [:decimal, x._decimal_shift(-1), x.fix, x.frac]
  p [:round, x.ceil, x.floor, x.truncate, x.round, x.round(1, :half_even)]
  p [:convert, x.to_i, x.to_int, x.to_f, x.to_r]
end
