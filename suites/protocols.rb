class Tick
  include Comparable
  attr_reader :x
  def initialize(x)
    @x = x
  end
  def <=>(other) = @x <=> other.x
  def succ = Tick.new(@x + 2)
  def hash = @x % 2
  def eql?(other) = @x == other.x
end

class HalfTick < Tick
  def x = @x / 2
end

class Converted
  def initialize(op, b, log)
    @op, @b, @log = op, b, log
  end
  def coerce(n)
    @log << n
    raise ArgumentError if @op == "raises"
    @op == "bad" ? [@b] : [n, @b]
  end
end

def trace(family, op, a, b, k)
  log = []
  answer = begin
    case family
    when "class_choice"
      type = op == "first" ? Tick : HalfTick
      type.new(a).x
    when "coercion_op"
      right = Converted.new(op, b, log)
      op == "less" ? a < right : a + right
    when "range_stride"
      first = Tick.new(a)
      last = Tick.new(a + k)
      item = Tick.new(a + b % 9)
      span = op == "closed" ? (first..last) : (first...last)
      [span.include?(item), span.cover?(item), span.map { |x| x.x }]
    when "custom_key"
      first = Tick.new(a)
      second = op == "duplicate" ? first.dup : Tick.new(op == "equal" ? a : a + 2)
      h = {first => b}
      h[second] = k
      [h.size, h[first], h[second], h.keys.first.equal?(first)]
    when "aggregate"
      xs = [a, b, k].take(k % 4)
      case op
      when "sum" then xs.reduce(0) { |memo, x| log << [memo, x]; memo + x }
      when "subtract" then xs.inject { |memo, x| log << [memo, x]; memo - x }
      when "stop" then xs.reduce(b) { |memo, x| log << [memo, x]; break a if x == a; memo + x }
      when "empty" then xs.take(0).inject { |memo, x| log << x; memo + x }
      end
    end
  rescue StandardError => e
    e.class.name.to_sym
  end
  [answer, log]
end
