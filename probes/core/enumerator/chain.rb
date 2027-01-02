# targets: Enumerator::Chain#each Enumerator::Chain#inspect Enumerator::Chain#rewind Enumerator::Chain#size
c = [1, nil].chain([], [2, 3])
seen = []
result = c.each do |x|
  seen << x
  break :stopped if x == 2
end
p [:first, c.inspect, c.size, seen, result]
p [:repeat, c.rewind.equal?(c), c.each.to_a]
