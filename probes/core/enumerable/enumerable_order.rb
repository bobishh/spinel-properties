# targets: Enumerable#min Enumerable#max Enumerable#minmax Enumerable#sort
[[], [4], [2, 1, 2, -3]].each do |xs|
  e = xs.each
  p [:limits, e.min, e.max, e.minmax, e.sort]
  p [:reverse, e.minmax { |a, b| b <=> a }, e.sort { |a, b| b <=> a }]
  p [:top, e.min(2), e.max(2), e.min(0)]
end
begin
  p [:negative, [1, 2].each.min(-1)]
rescue ArgumentError => e
  p [:negative, e.class]
end
