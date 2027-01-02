# targets: Array#each_index Array#reverse Array#reverse_each Array#sort! Array#sort_by!
xs = [3, -2, 0, 4]
seen = []
result = xs.each_index { |i| seen << [i, xs[i]] }
p [:indexes, result.equal?(xs), seen]
backwards = []
result = xs.reverse_each { |x| backwards << x }
p [:reverse, result.equal?(xs), backwards, xs.reverse, xs]
p [:sort, xs.sort! { |a, b| b <=> a }.equal?(xs), xs]
keys = []
p [:sort_by, xs.sort_by! { |n| keys << n; n.abs }.equal?(xs), xs, keys]
begin
  p [:mixed, [1, nil].sort!]
rescue ArgumentError => e
  p [:mixed, e.class]
end
