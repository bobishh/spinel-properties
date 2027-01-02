def trace(family, op, a, b, k)
  x = case op
      when "zero" then 0.0
      when "negative_zero" then -0.0
      when "fraction" then a / 8.0
      when "exponent" then b * 1.0e20
      end
  s = x.to_s
  [s.bytes, s.encoding.name, s.valid_encoding?]
end
