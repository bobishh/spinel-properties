# targets: Enumerable#compact
[[], [nil], [false, nil, 0, [], nil, 1]].each do |xs|
  p [:compact, xs.each.compact, xs]
end
