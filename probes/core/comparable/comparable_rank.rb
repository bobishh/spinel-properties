# targets: Comparable#< Comparable#<= Comparable#== Comparable#> Comparable#>=
class Rank
  include Comparable
  attr_reader :value
  def initialize(value)
    @value = value
  end
  def <=>(other)
    return nil unless other.is_a?(Rank)
    value <=> other.value
  end
end
a = Rank.new(2)
[1, 2, 3].each do |n|
  b = Rank.new(n)
  p [:order, n, a < b, a <= b, a == b, a > b, a >= b]
end
p [:equality, a == nil]
begin
  p [:unrelated, a > 3]
rescue ArgumentError => e
  p [:unrelated, e.class]
end
