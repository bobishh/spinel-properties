# targets: Enumerable#take_while Enumerable#drop_while Enumerable#cycle
[[], [0], [3, 0, 4], [1, 2, 0, 1]].each do |xs|
  e = xs.each
  before = []
  after = []
  prefix = e.take_while { |n| before << n; n > 0 }
  suffix = e.drop_while { |n| after << n; n > 0 }
  p [:span, prefix, before, suffix, after]
  [-1, 0, 2].each do |n|
    visits = []
    result = e.cycle(n) { |x| visits << x }
    p [:repeat, n, result, visits]
  end
end
