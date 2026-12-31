class WriteSlot
  def initialize(value, log)
    @value = value
    @log = log
  end

  def value
    @log << :read
    @value
  end

  def value=(n)
    @log << :write
    @value = n
    :writer
  end
end

class PairSource
  def initialize(a, b, log)
    @a = a
    @b = b
    @log = log
  end

  def to_ary
    @log << :to_ary
    [@a, @b]
  end

  def to_a
    @log << :to_a
    [@b, @a]
  end
end

def trace(family, op, a, b, k)
  log = []
  items = [a, b, 0]
  alias_of_items = items
  case family
  when "indexed_write"
    idx = k % 4
    result = begin
      case op
      when "or" then ((log << :receiver; items)[(log << :index; idx)] ||= (log << :rhs; b))
      when "and" then ((log << :receiver; items)[(log << :index; idx)] &&= (log << :rhs; b))
      when "add" then ((log << :receiver; items)[(log << :index; idx)] += (log << :rhs; b))
      when "bad_index" then (items[(log << :index; -4-k)] = (log << :rhs; b))
      when "raise_rhs" then (items[(log << :index; idx)] += (log << :rhs; raise "rhs"; b))
      end
    rescue StandardError => e
      e.class.name.to_sym
    end
    [result, log, alias_of_items]
  when "attribute_write"
    slot = WriteSlot.new(k.even? ? nil : a, log)
    result = begin
      case op
      when "or" then ((log << :receiver; slot).value ||= (log << :rhs; b))
      when "and" then ((log << :receiver; slot).value &&= (log << :rhs; b))
      when "add" then ((log << :receiver; slot).value += (log << :rhs; b))
      when "raise_rhs" then (slot.value = (log << :rhs; raise "rhs"; b))
      end
    rescue StandardError => e
      e.class.name.to_sym
    end
    [result, slot.value, log]
  when "unpack_convert"
    pair = PairSource.new(a, b, log)
    case op
    when "assign" then x, y = pair
    when "splat" then x, y = *pair
    when "multi" then (x, y), z = [pair, k]
    end
    [x, y, z, log]
  when "capture_write"
    x = a
    (k + 1).times do |i|
      case op
      when "local" then x += b
      when "shadow" then [b].each { |x| log << x + i }
      when "nested" then [i].each { |j| x += j + b }
      end
      log << x
    end
    [x, log]
  when "slice_write"
    i = k - 4
    result = begin
      case op
      when "range" then (items[i..1] = [b])
      when "start" then (items[i, b % 5 - 1] = [a])
      when "self" then (items[i, 1] = items)
      when "frozen" then (items.freeze[i, 1] = (log << :rhs; [a]))
      end
    rescue StandardError => e
      e.class.name.to_sym
    end
    [result, log, alias_of_items]
  end
end
