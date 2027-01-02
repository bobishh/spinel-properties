# targets: ObjectSpace::WeakMap#[] ObjectSpace::WeakMap#[]= ObjectSpace::WeakMap#delete ObjectSpace::WeakMap#each ObjectSpace::WeakMap#each_key ObjectSpace::WeakMap#each_pair ObjectSpace::WeakMap#each_value ObjectSpace::WeakMap#include? ObjectSpace::WeakMap#inspect ObjectSpace::WeakMap#key? ObjectSpace::WeakMap#keys ObjectSpace::WeakMap#length ObjectSpace::WeakMap#member? ObjectSpace::WeakMap#size ObjectSpace::WeakMap#values
map = ObjectSpace::WeakMap.new
a = +"same"
b = +"same"
data = [1]
map[a] = data
map[b] = false
p [:identity, map[a].equal?(data), map[b], map[+"same"], map.key?(a), map.include?(b), map.member?(+"same")]
p [:size, map.size, map.length, map.keys.include?(a), map.values.include?(false), map.inspect.include?("WeakMap")]
pairs = []
map.each { |k,v| pairs << [k.equal?(a), v] }
other = []
map.each_pair { |k,v| other << [k.equal?(a), v] }
keys = []
values = []
map.each_key { |k| keys << k }
map.each_value { |v| values << v }
p [:entries, pairs.include?([true, data]), other.include?([false, false]), keys.size, values.size]
p [:delete, map.delete(a), map.delete(a) { :missing }, map.key?(b), data]
