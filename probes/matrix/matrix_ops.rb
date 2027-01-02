# targets: Matrix#* Matrix#** Matrix#+ Matrix#+@ Matrix#- Matrix#-@ Matrix#/ Matrix#coerce Matrix#inverse Matrix#inv
require "matrix"
m = Matrix[[2, 1], [0, 1]]
n = Matrix.I(2)
p [:operations, m * m, m + n, m - n, +m, -m, m / 2]
p [:power, m ** 0, m ** -1, m.inverse, m.inv]
a, b = m.coerce(2)
p [:coerce, a * b, b.equal?(m)]
begin
  Matrix.zero(2).inv
rescue StandardError => e
  p [:singular, e.class]
end
