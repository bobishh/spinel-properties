# targets: Array#& Array#- Array#| Array#*
[[], [1, 1], [3, 1, 2, 1], [nil, false, 1, 1.0, nil]].each do |xs|
  ys = [1.0, 2, nil, 2]
  p [:order, xs, xs & ys, xs - ys, xs | ys, xs]
end
xs = [[3]]
twice = xs * 2
twice[0] << 4
p [:repeat, xs, twice, xs * 0]
p [:join, [1, nil, [2, 3]] * ":"]
begin
  p [:invalid, xs * -1]
rescue ArgumentError => e
  p [:invalid, e.class, xs]
end
