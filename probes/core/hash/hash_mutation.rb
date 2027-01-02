# targets: Hash#store Hash#update Hash#filter!
h = {a: 3, b: 5}
p [:assign, h.store(:c, 4), h.store(:a, nil), h.to_a]
calls = []
result = h.update({b: 7, d: 2}, {b: 1, c: 0}) do |key, old, fresh|
  calls << [key, old, fresh]
  old - fresh
end
p [:merge, result.equal?(h), calls, h.to_a]
filtered = h.filter! { |k, v| v && v.positive? }
p [:removed, filtered.equal?(h), h.to_a]
p [:unchanged, h.filter! { |k, v| true }.nil?, h.to_a]
h.freeze
begin
  p [:frozen, h.store(:z, 6)]
rescue FrozenError => e
  p [:frozen, e.class, h.to_a]
end
