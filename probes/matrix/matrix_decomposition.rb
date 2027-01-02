# targets: Matrix#eigen Matrix#eigensystem Matrix#lup Matrix#lup_decomposition
require "matrix"
[Matrix.diagonal(2, 3), Matrix[[1, 1], [1, 1]]].each do |m|
  p [:spectrum, m.eigen.eigenvalues.map { |n| n.round(5) }.sort, m.eigensystem.eigenvalues.size]
  lu = m.lup
  p [:factor, lu.p * m == lu.l * lu.u, m.lup_decomposition.singular?]
end
