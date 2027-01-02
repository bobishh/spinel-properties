# targets: ObjectSpace::WeakKeyMap#[] ObjectSpace::WeakKeyMap#[]= ObjectSpace::WeakKeyMap#clear ObjectSpace::WeakKeyMap#delete ObjectSpace::WeakKeyMap#getkey ObjectSpace::WeakKeyMap#inspect ObjectSpace::WeakKeyMap#key?
map = ObjectSpace::WeakKeyMap.new
a = +"same"
b = +"same"
map[a] = 1
p [:equal, map[b], map.key?(b), map.getkey(b).equal?(a), map.inspect.include?("WeakKeyMap")]
p [:delete, map.delete(b), map.delete(a) { :absent }, map.getkey(a)]
map[a] = false
p [:clear, map.key?(a), map.clear.equal?(map), map.key?(a)]
begin
  map[3] = nil
rescue ArgumentError => e
  p [:immediate, e.class]
end
