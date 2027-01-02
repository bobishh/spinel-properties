# targets: Matrix.combine Matrix.hstack Matrix.vstack Matrix#combine Matrix#hstack Matrix#vstack Matrix#rotate_entries Matrix#t Matrix#transpose Matrix#entrywise_product Matrix#hadamard_product
require "matrix"
m = Matrix[[1, 2]]
n = Matrix[[3, 4]]
p [:combine, Matrix.combine(m, n) { |a,b| a-b }, m.combine(n) { |a,b| a+b }]
p [:stack, m.hstack(n), Matrix.hstack(n,m), m.vstack(n), Matrix.vstack(n,m)]
p [:product, m.entrywise_product(n), m.hadamard_product(n)]
p [:rotate, m.rotate_entries(-1), m.rotate_entries(4), m.t, m.transpose]
begin
  m.hstack(n.t)
rescue StandardError => e
  p [:incompatible, e.class]
end
