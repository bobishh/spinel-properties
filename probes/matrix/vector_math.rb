# targets: Vector#* Vector#+ Vector#+@ Vector#- Vector#-@ Vector#/ Vector#coerce Vector#elements_to_f Vector#elements_to_i Vector#elements_to_r Vector#round
require "matrix"
a = Vector[0.5, -2.75]
b = Vector[1, 2]
p [:ops, a * 3, a + b, +a, a - b, -b, b / 2]
s, v = a.coerce(3)
p [:coerce, s * v, v.equal?(a)]
p [:cast, a.round(1), a.elements_to_f, a.elements_to_i, a.elements_to_r]
begin
  a + Vector[]
rescue StandardError => e
  p [:mismatch, e.class]
end
