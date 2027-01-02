# targets: Set.[] Set#empty? Set#flatten Set#include? Set#inspect Set#join Set#length Set#member? Set#size Set#to_a Set#to_s Set#to_set
[Set[], Set[nil, false, "x", false], Set[Set[1, 2], Set[2, 3]]].each do |s|
  p [:content, s.empty?, s.size, s.length, s.to_a, s.to_set.equal?(s)]
  p [:lookup, s.include?(nil), s.member?(false)]
  p [:shape, s.flatten.to_a, s.join("/"), s.inspect, s.to_s]
end
