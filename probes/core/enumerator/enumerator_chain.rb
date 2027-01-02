# targets: Enumerator#+ Enumerator#inspect
left = [2, 4]
right = [6]
chain = left.each + right.each
p [:chain, chain.size, chain.to_a]
left << 5
p [:live, chain.size, chain.to_a]
p [:empty, ([].each + [false, nil].each).to_a]
p [:describe, [2, 4].each.inspect, [].each_with_object(:m).inspect]
begin
  p [:invalid, ([1].each + 2).to_a]
rescue NoMethodError => e
  p [:invalid, e.class, e.name]
end
