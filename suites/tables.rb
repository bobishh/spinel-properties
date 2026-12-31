def trace(family, op, a, b, k)
  log = []
  case family
  when "hash_default"
    h = Hash.new { |map, key| log << key; map[key] = key + b }
    h[a] = nil if op == "nil"
    h[a] = false if op == "false"
    first = op == "fetch" ? h.fetch(a) { |x| log << :fetch; x - k } : h[a]
    [first, h[a], log, h.keys, h.values]
  when "key_identity"
    first = a.to_s
    second = op == "same" ? first : first.dup
    h = {}
    h.compare_by_identity unless op == "equal"
    h[first] = b
    h[second] = k
    [h.size, h[first], h[second], h.values, h.compare_by_identity?]
  when "mutation_lookup"
    key = [a]
    h = {key => b}
    # A mutated key has no reliable lookup until the index is rebuilt.
    unless op == "before"
      key << k
      h.rehash
    end
    removed = h.delete(key) if op == "delete"
    [h[key], h.key?(key), removed, h.size, h.keys]
  when "merge_trace"
    h = {a => b, a + 1 => k}
    other = {a => k, a + 2 => b, a + 1 => a}
    result = begin
      if op == "copy"
        h.merge(other) { |key, x, y| log << key; x - y }.values
      else
        h.merge!(other) do |key, x, y|
          log << key
          raise "stop" if op == "fail" && key == a + 1
          x - y
        end.values
      end
    rescue RuntimeError
      :raised
    end
    [result, h.keys, h.values, log]
  when "hash_select"
    h = {a => b, b => a, k => k}
    result = case op
             when "delete_if" then h.delete_if { |x, y| log << x; x < y }
             when "keep_if" then h.keep_if { |x, y| log << x; x < y }
             when "reject" then h.reject! { |x, y| log << x; x < y }
             when "select" then h.select! { |x, y| log << x; x < y }
             end
    [result.nil?, h.keys, h.values, log]
  end
end
