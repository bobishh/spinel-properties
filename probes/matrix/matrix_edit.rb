# targets: Matrix#[]= Matrix#collect Matrix#collect! Matrix#map Matrix#map! Matrix#freeze Matrix#hash Matrix#eql? Matrix#== Matrix#inspect Matrix#to_s
require "matrix"
m = Matrix[[1,2],[3,4]]
copy = m.dup
m[-1, 0] = -1
p [:set, m.inspect, copy.to_s, m == copy, m.eql?(m.dup), m.hash == m.dup.hash]
p [:map, m.map { |x| -x }, m.collect(:diagonal) { |x| x + 10 }, m]
p [:mutation, m.map! { |x| x + 1 }.equal?(m), m.collect!(:lower) { |x| x * 2 }]
m.freeze
begin
  m[0, 0] = 5
rescue FrozenError => e
  p [:frozen, e.class, m]
end
