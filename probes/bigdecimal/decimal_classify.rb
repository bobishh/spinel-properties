# targets: BigDecimal#abs BigDecimal#finite? BigDecimal#infinite? BigDecimal#inspect BigDecimal#nan? BigDecimal#nonzero? BigDecimal#sign BigDecimal#split BigDecimal#to_s BigDecimal#zero?
require "bigdecimal"
["0", "-0", "12.50", "-Infinity", "Infinity", "NaN"].each do |s|
  x = BigDecimal(s)
  p [:traits, s, x.finite?, x.infinite?, x.nan?, x.zero?, x.nonzero?.nil?, x.sign]
  p [:parts, x.inspect, x.to_s("F"), x.abs.to_s, x.split]
end
