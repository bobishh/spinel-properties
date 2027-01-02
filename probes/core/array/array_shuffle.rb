# targets: Array#shuffle!
[[], [1], [3, -2, 1, 3, -2]].each do |xs|
  before = xs.sort
  result = xs.shuffle!
  p [:shuffle, result.equal?(xs), before, xs.sort]
end
xs = [1, 2, 3].freeze
begin
  xs.shuffle!
  p [:frozen, :unexpected]
rescue FrozenError => e
  p [:frozen, e.class, xs]
end
