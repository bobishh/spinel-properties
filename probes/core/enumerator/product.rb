# targets: Enumerator::Product#each Enumerator::Product#inspect Enumerator::Product#rewind
[Enumerator.product([1, 2], [nil, 3]), Enumerator.product([1], [])].each do |product|
  seen = []
  product.each { |xs| seen << xs }
  p [:first, product.inspect, seen]
  p [:again, product.rewind.equal?(product), product.each.to_a]
end
