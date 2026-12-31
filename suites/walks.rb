def array_future(a, op, value)
  e = a.each_with_index
  result = e.map do |v, i|
    if i == 0
      a[1] = value if op == "write"
      a.pop if op == "delete"
    end
    [v, i]
  end
  [result, a]
end

def hash_future(h, op, value)
  e = h.map
  result = e.map do |pair|
    if pair[0] == 0
      h[1] = value if op == "write"
      h.delete(1) if op == "delete"
    end
    pair
  end
  [result, h]
end

def hash_insert(h, op, value)
  e = case op
      when "map" then h.map
      when "each" then h.each
      when "each_pair" then h.each_pair
      end
  result = begin
    e.map { |pair| h[2] = value; pair }
  rescue StandardError => err
    err.class.name.to_sym
  end
  [result, h]
end

def stored_index(a, op, value, offset)
  e = op == "map" ? a.map : a.each
  seen = []
  e.with_index(offset) do |v, i|
    a[1] = value if i == offset
    seen << v
    v
  end
  [seen, a]
end

def closed_queue(op, flag, data)
  q = Queue.new
  data.each { |v| q.push(v) }
  q.close
  recv = [q, data][op.start_with?("array") ? 1 : 0]
  result = begin
    op.end_with?("pop") ? recv.pop(flag) : recv.shift(flag)
  rescue StandardError => err
    err.class.name.to_sym
  end
  [result, recv.size, q.closed?]
end

def run_request(f)
  op = f[1]
  if f[0] == "symbol_range"
    a = f[2].to_sym
    b = f[3].to_sym
    x = f[4].to_sym
    range = op == "inclusive" ? (a..b) : (a...b)
    return [range.include?(x), range.member?(x), range.cover?(x)]
  end
  return closed_queue(op, f[2].to_i, f[3].split(",").map(&:to_i)) if f[0] == "closed_queue"
  data = f[2].split(",").map(&:to_i)
  value = f[3].to_i
  case f[0]
  when "array_future" then array_future(data, op, value)
  when "hash_future" then hash_future({0 => data[0], 1 => data[1]}, op, value)
  when "hash_insert" then hash_insert({0 => data[0], 1 => data[1]}, op, value)
  when "stored_index" then stored_index(data, op, value, f[4].to_i)
  end
end
