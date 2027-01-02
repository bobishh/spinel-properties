# targets: Vector#[]= Vector#each Vector#each2 Vector#collect Vector#collect! Vector#collect2 Vector#map Vector#map! Vector#map2 Vector#freeze
require "matrix"
v = Vector[1,2,3]
u = Vector[4,5,6]
v[-1] = -1
p [:walk, v.each.to_a, v.each2(u).to_a]
p [:single, v.map { |x| -x }, v.collect { |x| x + 1 }]
p [:pairs, v.map2(u) { |x,y| x + y }, v.collect2(u) { |x,y| x * y }]
p [:mutate, v.map! { |x| x - 1 }.equal?(v), v.collect! { |x| x ** 2 }]
v.freeze
begin
  v[0] = 1
rescue FrozenError => e
  p [:frozen, e.class, v]
end
