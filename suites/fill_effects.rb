def trace(family, op, a, b, k)
  xs = [a, b, k]
  calls = []
  xs.freeze if op == "before"
  result = xs.fill do |i|
    calls << i
    xs.freeze if op == "first" || (op == "later" && i == k % 3)
    i
  end
  [result.equal?(xs), xs, calls, xs.frozen?]
rescue StandardError => error
  [error.class.name, xs, calls, xs.frozen?]
end
