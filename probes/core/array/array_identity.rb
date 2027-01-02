# targets: Array#<=> Array#== Array#eql? Array#hash Array#to_a Array#to_ary Array#deconstruct Array#inspect Array#to_s
left = [1, [2]]
[[1, [2]], [1.0, [2]], [1, [3]], [1], [1, nil]].each do |right|
  p [:compare, right, left == right, left.eql?(right), left <=> right]
end
p [:hash, left.hash == [1, [2]].hash]
p [:aliases, left.to_a.equal?(left), left.to_ary.equal?(left), left.deconstruct.equal?(left)]
row = ["a\nb", :x, [nil, false]]
p [:render, row.inspect, row.to_s]
