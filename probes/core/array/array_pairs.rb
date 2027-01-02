# targets: Array#to_h
p [:duplicates, [[:a, 2], [:b, false], [:a, 3]].to_h.to_a]
p [:block, [2, 4, 5].to_h { |n| [n % 2, n] }.to_a]
begin
  p [:length, [[:a, 2], [:b]].to_h.to_a]
rescue ArgumentError => e
  p [:length, e.class]
end
begin
  p [:scalar, [[:a, 2], nil].to_h.to_a]
rescue TypeError => e
  p [:scalar, e.class]
end
