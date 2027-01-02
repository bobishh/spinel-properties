# targets: Enumerator::Generator#each Enumerator::Yielder#to_proc Enumerator::Producer#each
g = Enumerator::Generator.new do |y|
  [1, nil, 3].each(&y.to_proc)
  :complete
end
seen = []
result = g.each { |x| seen << x }
p [:all, result, seen]
p [:break, g.each { |x| break :nil if x.nil? }]
producer = Enumerator.produce(1) { |x| x + 2 }
values = []
producer.each do |x|
  values << x
  break if values.length == 3
end
p [:bounded, values]
