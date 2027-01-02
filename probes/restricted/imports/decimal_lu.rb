# targets: LUSolve.ludecomp LUSolve.lusolve
require "rubygems"
require "bigdecimal/ludcmp"
zero = BigDecimal("0")
one = BigDecimal("1")
matrix = [2, 1, 1, 3].map { |v| BigDecimal(v) }
rhs = [BigDecimal(5), BigDecimal(5)]
order = LUSolve.ludecomp(matrix, 2, zero, one)
p [order, LUSolve.lusolve(matrix, rhs, order, zero)]
begin
  LUSolve.ludecomp([zero], 1, zero, one)
rescue RuntimeError => e
  p [:singular, e.message]
end
