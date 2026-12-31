class Score
  include Comparable
  attr_reader :n, :log
  def initialize(n, log)
    @n = n
    @log = log
  end
  def compute(x)
    @log << :base
    block_given? ? yield(@n + x) : @n + x
  end
  alias snapshot compute
  def <=>(other)
    @n <=> other.n
  end
end

class Bonus < Score
  def compute(x)
    @log << :child
    super(x + 1) + 1
  end

  def snapshot(x)
    super
  end
end

class Carry < Bonus
end

def trace(family, op, a, b, k)
  log = []
  case family
  when "virtual_call"
    item = case op
           when "base" then Score.new(a, log)
           when "child" then Bonus.new(a, log)
           when "inherited" then Carry.new(a, log)
           end
    [item.compute(b), log]
  when "super_call"
    child = Bonus.new(a, log)
    result = case op
             when "implicit" then child.snapshot(b)
             when "explicit" then child.compute(b)
             when "block" then child.compute(b) { |x| log << :block; x - k }
             end
    [result, log]
  when "method_alias"
    item = Bonus.new(a, log)
    result = case op
             when "original" then item.compute(b)
             when "snapshot" then item.snapshot(b)
             when "bound" then item.method(:snapshot).call(b)
             end
    [result, log]
  when "object_copy"
    original = Score.new(a, log).freeze
    copy = case op
           when "dup" then original.dup
           when "clone" then original.clone
           when "clone_thawed" then original.clone(freeze: false)
           end
    copy.log << b
    [copy.equal?(original), copy.frozen?, copy.n, original.log, copy.log.equal?(log)]
  when "order_value"
    n = Score.new(a, log)
    lo = Score.new(b, log)
    hi = Score.new(b + k, log)
    case op
    when "between" then [n.between?(lo, hi)]
    when "clamp" then [n.clamp(lo, hi).n]
    when "min" then [[n, lo, hi].min.n]
    when "max" then [[n, lo, hi].max.n]
    end
  end
end
