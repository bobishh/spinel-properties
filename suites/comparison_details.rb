def trace(family, op, a, b, k)
  stage = :construct
  limit = Complex(b, k - 3)
  n = a < 0 ? nil : a
  if op == "next" || op == "size"
    cursor = a.upto(limit)
    stage = :read
    return [stage, op == "next" ? cursor.next : cursor.size]
  end
  stage = :compare
  result = case op
           when "lt" then a < limit
           when "le" then a <= limit
           when "gt" then (a + 0.5) > limit
           when "ge" then (a + 0.5) >= limit
           when "nullable" then n < limit
           when "upto" then a.upto(limit) { |i| break i }
           when "downto" then a.downto(limit) { |i| break i }
           end
  [stage, result]
rescue NoMethodError => error
  [stage, error.class.name, error.name, error.receiver, error.args, error.private_call?]
rescue StandardError => error
  [stage, error.class.name]
end
