# targets: Matrix#antisymmetric? Matrix#diagonal? Matrix#hermitian? Matrix#lower_triangular? Matrix#normal? Matrix#orthogonal? Matrix#permutation? Matrix#regular? Matrix#singular? Matrix#skew_symmetric? Matrix#square? Matrix#symmetric? Matrix#unitary? Matrix#upper_triangular? Matrix#zero?
require "matrix"
[Matrix.zero(2), Matrix[[0,1],[1,0]], Matrix[[0,-1],[1,0]], Matrix[[1,2],[0,1]]].each do |m|
  p [:shape, m.square?, m.zero?, m.diagonal?, m.lower_triangular?, m.upper_triangular?]
  p [:symmetry, m.symmetric?, m.skew_symmetric?, m.antisymmetric?, m.hermitian?, m.normal?]
  p [:inverse, m.unitary?, m.orthogonal?, m.permutation?, m.regular?, m.singular?]
end
