# targets: Matrix::Scalar#* Matrix::Scalar#** Matrix::Scalar#+ Matrix::Scalar#- Matrix::Scalar#/
require "matrix"
s = Matrix::Scalar.new(4)
v = Vector[1, 2]
p [:scale, s * v, (s + 1) * v, (s - 4) * v, (s ** 0) * v, (s / 2) * v]
begin
  s + v
rescue StandardError => e
  p [:bad, e.class]
end
