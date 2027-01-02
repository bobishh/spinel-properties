# targets: Numeric#% Numeric#-@ Numeric#abs Numeric#angle Numeric#arg Numeric#ceil Numeric#denominator Numeric#div Numeric#fdiv Numeric#floor Numeric#magnitude Numeric#modulo Numeric#negative? Numeric#nonzero? Numeric#numerator Numeric#phase Numeric#polar Numeric#positive? Numeric#round Numeric#to_int Numeric#truncate Numeric#zero?
class Quantity < Numeric
  def initialize(value)
    @value = value
  end
  def <=>(other) = @value <=> other
  def ==(other) = @value == other
  def to_f = @value.to_f
  def to_i = @value.to_i
  def to_r = @value.to_r
  def -(other) = @value - other
  def /(other) = @value / other
end
[-3.5, 0.0, 3.5].each do |x|
  n = Quantity.new(x)
  p [:sign, x, n.negative?, n.positive?, n.zero?, n.nonzero?.nil?]
  p [:absolute, -n, n.abs.to_f, n.magnitude.to_f, n.polar[0].to_f, n.polar[1], n.angle, n.arg, n.phase]
  p [:ratio, n.numerator, n.denominator, n.ceil, n.floor, n.round, n.truncate, n.to_int]
  p [:division, n.div(2), n.fdiv(2), n.modulo(2), n % 2]
end
