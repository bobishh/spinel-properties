# targets: SingleForwardable#def_delegator SingleForwardable#def_delegators SingleForwardable#def_single_delegator SingleForwardable#def_single_delegators SingleForwardable#delegate SingleForwardable#single_delegate
require "forwardable"
class Box
  extend SingleForwardable
  @values = [1, 2, 3]
  def_delegator :@values, :first, :start
  def_delegators :@values, :last, :size
  def_single_delegator :@values, :join, :concat
  def_single_delegators :@values, :map, :empty?
  delegate :sum => :@values
  single_delegate :reverse => :@values
end
p [:direct, Box.start, Box.last, Box.size, Box.empty?, Box.concat("/")]
p [:block, Box.map { |x| x * 2 }, Box.sum, Box.reverse]
