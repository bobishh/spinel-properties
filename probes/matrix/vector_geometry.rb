# targets: Vector#angle_with Vector#dot Vector#cross Vector#cross_product Vector#inner_product Vector#independent? Vector.independent? Vector#magnitude Vector#norm Vector#normalize Vector#r
require "matrix"
a = Vector[1, 0, 0]
b = Vector[0, 1, 0]
p [:cross, a.cross(b), b.cross_product(a), a.cross(a)]
p [:dot, a.dot(b), a.inner_product(a), a.angle_with(b).round(4)]
p [:independent, a.independent?(b), Vector.independent?(a, b, a)]
v = Vector[3, 4]
p [:norm, v.r, v.norm, v.magnitude, v.normalize.round(3)]
begin
  Vector.zero(2).normalize
rescue StandardError => e
  p [:zero, e.class]
end
