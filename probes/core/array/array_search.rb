# targets: Array#bsearch
xs = [1, 2, 2, 5, 8]
[0, 1, 2, 3, 7, 8, 9].each do |key|
  p [:search, key, xs.bsearch { |n| n >= key }, xs.bsearch { |n| key <=> n }]
end
p [:empty, [].bsearch { |n| true }]
begin
  p [:invalid, xs.bsearch { |n| :wrong }]
rescue TypeError => e
  p [:invalid, e.class]
end
