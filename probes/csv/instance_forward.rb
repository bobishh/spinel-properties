# targets: Forwardable#def_delegator Forwardable#def_delegators Forwardable#def_instance_delegator Forwardable#def_instance_delegators Forwardable#delegate Forwardable#instance_delegate Forwardable._delegator_method Forwardable.debug Forwardable.debug=
require "csv"
class Box
  extend Forwardable
  def initialize(xs)
    @xs = xs
  end
  def_delegator :@xs, :first, :start
  def_delegators :@xs, :last, :size
  def_instance_delegator :@xs, :join, :concat
  def_instance_delegators :@xs, :map, :empty?
  delegate :sum => :@xs
  instance_delegate :reverse => :@xs
end
Forwardable.debug = false
p [:method, Forwardable.debug, Forwardable._delegator_method(Box, :@xs, :[], :at).class]
[Box.new([]), Box.new([1, 2, 3])].each do |b|
  p [:direct, b.start, b.last, b.size, b.empty?, b.concat("/")]
  p [:block, b.map { |x| x * 2 }, b.sum, b.reverse]
end
