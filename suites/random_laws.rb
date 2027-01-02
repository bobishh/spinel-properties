# Compare repeatability and bounds within each engine, including invalid bounds.
def range_law(op, left, right, low, high)
  range = case op
          when "inclusive" then low..high
          when "exclusive" then low...high
          when "float" then low.to_f..high.to_f
          when "open_float" then low.to_f...high.to_f
          when "limit" then high
          end
  x = left.rand(range)
  same = x == right.rand(range)
  typed = op == "float" || op == "open_float" ? x.is_a?(Float) : x.is_a?(Integer)
  bounded = op == "limit" ? x >= 0 && x < high : range.cover?(x)
  [same, typed, bounded]
rescue StandardError => error
  [error.class.name]
end

def trace(family, op, a, b, k)
  left = Random.new(a)
  right = Random.new(a)
  if family == "random_ranges"
    return Array.new(3) { range_law(op, left, right, b, op == "limit" ? b : b + k - 2) }
  end
  values = [a, b, a + 1, b + 2, 0]
  before = values.dup
  case op
  when "bytes"
    bytes = left.bytes(k)
    [bytes == right.bytes(k), bytes.bytesize, bytes.encoding.name]
  when "shuffle"
    shuffled = values.shuffle(random: left)
    [shuffled == values.shuffle(random: right), shuffled.sort == before.sort, values == before]
  when "sample"
    sample = values.sample(k, random: left)
    rest = before.dup
    valid = sample.all? do |v|
      i = rest.index(v)
      !i.nil? && !rest.delete_at(i).nil?
    end
    [sample == values.sample(k, random: right), sample.size, valid, values == before]
  end
end
