# targets: Matrix#adjugate Matrix#cofactor Matrix#cofactor_expansion Matrix#det Matrix#det_e Matrix#determinant Matrix#determinant_e Matrix#first_minor Matrix#laplace_expansion Matrix#minor Matrix#rank Matrix#rank_e Matrix#tr Matrix#trace
require "matrix"
[Matrix[[1,2],[2,4]], Matrix[[1,2],[3,4]]].each do |m|
  p [:det, m.det, m.det_e, m.determinant, m.determinant_e, m.rank, m.rank_e, m.trace, m.tr]
  p [:expand, m.adjugate, m.cofactor(0,1), m.cofactor_expansion(row: 0), m.laplace_expansion(column: 1)]
  p [:minor, m.first_minor(0,0), m.minor(0..1, 1..1), m.minor(3,1,0,1)]
end
