def lookup_reentry(op, a, b, k)
  log = []
  h = Hash.new do |map, key|
    log << key
    if key == k
      v = map[k + 1]
      raise "nested lookup" if op == "raise"
      map.default = b if op == "replace"
      map[key] = v + a
    else
      map[key] = b
    end
  end
  original = h.default_proc
  result = begin
    h[k]
  rescue StandardError => error
    error.class.name
  end
  [result, log, h.default_proc.equal?(original), h[k + 1], h[k + 2], h.to_a]
end

def lazy_replay(op, values, k)
  log = []
  stream = values.lazy.map do |v|
    log << v
    raise "stop" if op == "raise" && k > 1 && log.length == 2
    v * 2
  end
  stream = stream.select { |v| v > 0 } if op == "select"
  prefix = stream.take(k)
  first = begin
    prefix.force
  rescue StandardError => error
    error.class.name
  end
  values << k
  [first, log.length, prefix.force, log]
end

def delete_interrupt(op, values, k)
  log = []
  result = values.delete_if do |v|
    log << v
    if log.length == k
      break :stopped if op == "break"
      raise "stop" if op == "raise"
    end
    v.odd?
  end
  [result.equal?(values), result, log, values]
rescue StandardError => error
  [error.class.name, log, values]
end

def trace(family, op, a, b, k)
  case family
  when "default_reentry" then lookup_reentry(op, a, b, k)
  when "lazy_replay" then lazy_replay(op, [a, b, a + 1], k)
  when "delete_interrupt" then delete_interrupt(op, [a, b, a + 1, b - 1], k)
  end
end
