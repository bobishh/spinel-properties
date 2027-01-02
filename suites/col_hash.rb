def hash_shift(a, b)
  h = Hash.new(a - 1)
  h[1] = a
  h[0] = b
  [h.shift, h.shift, h.shift, h.default, h.size]
end

def hash_lookup(a, b)
  log = []
  h = Hash.new { |map, k| log << k; map[k] = a + k }
  h[0] = b
  values = h.values_at(1, 0, 1, 2)
  [values, log, h.to_a]
end

def hash_copy(a, b)
  h = Hash.new(a)
  other = Hash.new(b)
  h[0] = a
  other[1] = b
  same = h.replace(other).equal?(h)
  other[2] = a
  other[1] = a
  [same, h.default, h.to_a, other.to_a]
end

def hash_relation(a, b, op)
  left = {0 => a, 1 => b}
  right = {1 => b, 0 => a}
  case op
  when "less" then right.delete(0)
  when "more" then right[2] = b
  when "conflict" then right[1] = b + 1
  end
  [left < right, left <= right, left > right, left >= right]
end

def run_request(f)
  a = f[1].to_i
  b = f[2].to_i
  case f[0]
  when "col_shift" then hash_shift(a, b)
  when "col_lookup" then hash_lookup(a, b)
  when "col_compact_hash"
    mixed = {0 => a, 1 => false, 2 => f[2] == "nil" ? nil : a}
    copy = mixed.compact
    [copy.equal?(mixed), copy.to_a, mixed.compact!.nil?, mixed.to_a]
  when "col_hash_pair"
    pairs = {0 => a, 1 => b, 2 => a}
    n = f[3].to_i
    [pairs.assoc(n), pairs.rassoc(n), pairs.key(n)]
  when "col_hash_flat" then {0 => [a, [b]], 1 => [a]}.flatten(f[3].to_i)
  when "col_hash_order" then hash_relation(a, b, f[3])
  when "col_hash_copy" then hash_copy(a, b)
  when "col_hash_drop"
    h = {0 => a, 1 => nil}
    key = f[3].to_i
    first = h.delete(key) { |k| k + b }
    second = h.delete(key) { |k| k + b }
    [first, second, h.to_a]
  end
end
