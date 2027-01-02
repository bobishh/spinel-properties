# targets: Vector.[] Vector.basis Vector.elements Vector.zero Vector#[] Vector#component Vector#element Vector#size Vector#to_a Vector#to_s Vector#inspect Vector#to_matrix Vector#covector Vector#zero? Vector#hash Vector#eql? Vector#==
require "matrix"
[Vector[], Vector.zero(3), Vector.basis(size: 3, index: 1)].each do |v|
  copy = Vector.elements(v.to_a)
  p [:shape, v.inspect, v.to_s, v.size, v.zero?, v[-1], v.component(3), v.element(0)]
  p [:copy, v == copy, v.eql?(copy), v.hash == copy.hash, v.covector, v.to_matrix]
end
