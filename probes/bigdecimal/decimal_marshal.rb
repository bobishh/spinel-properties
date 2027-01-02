# targets: BigDecimal#_dump BigDecimal._load
require "bigdecimal"
["0", "-0.002", "12345", "Infinity"].each do |s|
  x = BigDecimal(s)
  raw = x._dump(0)
  copy = BigDecimal._load(raw)
  p [:copy, s, raw, copy == x, copy.sign == x.sign]
end
begin
  p [:invalid, BigDecimal._load("bad")]
rescue TypeError => e
  p [:invalid, e.class]
end
