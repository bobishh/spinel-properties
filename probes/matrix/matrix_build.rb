# targets: Matrix.I Matrix.[] Matrix.build Matrix.column_vector Matrix.columns Matrix.diagonal Matrix.empty Matrix.identity Matrix.row_vector Matrix.rows Matrix.scalar Matrix.unit Matrix.zero
require "matrix"
m = Matrix[[1, 2], [3, 4]]
p [:forms, Matrix.rows([[1,2],[3,4]]) == m, Matrix.columns([[1,3],[2,4]]) == m]
p [:identity, Matrix.I(2), Matrix.unit(2), Matrix.identity(0), Matrix.zero(1, 3), Matrix.empty(0, 3)]
p [:diagonal, Matrix.diagonal(3, 0), Matrix.scalar(2, -1), Matrix.build(2, 3) { |i, j| i - j }]
p [:edges, Matrix.row_vector([]), Matrix.column_vector([1])]
begin
  Matrix.rows([[1], []])
rescue StandardError => e
  p [:ragged, e.class]
end
