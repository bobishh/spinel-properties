# targets: Newton.nlsolve Newton.norm
require "rubygems"
require "bigdecimal/newton"
class Offset
  def zero = BigDecimal("0")
  def one = BigDecimal("1")
  def two = BigDecimal("2")
  def ten = BigDecimal("10")
  def eps = BigDecimal("1e-12")
  def values(x) = [x.first - two]
end
f = Offset.new
x = [f.one]
p [:initial, Newton.norm(f.values(x), f.zero)]
p [:at_root, Newton.nlsolve(f, [f.two])]
begin
  p [:iterate, Newton.nlsolve(f, x), x]
rescue NoMethodError => e
  p [:iteration_error, e.name, x]
end
