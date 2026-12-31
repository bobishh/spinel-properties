%w[m0 m M u].each do |fmt|
  b = "".b
  ["a"].pack(fmt, buffer: b)
  p [b, b.encoding.name]
end
