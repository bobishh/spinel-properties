# targets: Jacobian.dfdxi Jacobian.isEqual Jacobian.jacobian
require "rubygems"
require "bigdecimal/jacobian"
class LinearPair
  def zero = 0.0
  def one = 1.0
  def two = 2.0
  def ten = 10.0
  def eps = 1.0e-8
  def values(x) = [x[0] + 2*x[1], x[0] - x[1]]
end
f = LinearPair.new
x = [2.0, 1.0]
y = f.values(x)
p [:near, Jacobian.isEqual(1.0, 1.0 + 1.0e-10), Jacobian.isEqual(1.0, 2.0)]
p [:column, Jacobian.dfdxi(f, y, x, 1).map { |v| v.round(6) }, x]
p [:matrix, Jacobian.jacobian(f, y, x).map { |v| v.round(6) }, x]
