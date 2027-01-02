# targets: Matrix::CoercionHelper.check_int Matrix::CoercionHelper.check_range Matrix::CoercionHelper.coerce_to Matrix::CoercionHelper.coerce_to_int Matrix::CoercionHelper.coerce_to_matrix
require "matrix"
c = Matrix::CoercionHelper
p [:cast, c.coerce_to(2.9, Integer, :to_int), c.coerce_to_int(1.5), c.coerce_to_matrix(Vector[1,2])]
p [:index, c.check_int(-1, 2, :row), c.check_range(0..1, 2, :column)]
begin
  c.check_int(2, 2, :row)
rescue StandardError => e
  p [:past, e.class]
end
