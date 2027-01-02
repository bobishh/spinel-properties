def int_span(a, b, edge)
  edge == "open" ? (a...b) : (a..b)
end

def extrema(span, n)
  lo = begin
    span.min(n)
  rescue ArgumentError
    :invalid
  end
  hi = begin
    span.max(n)
  rescue ArgumentError
    :invalid
  end
  [lo, hi]
end

def run_request(f)
  a = f[1].to_i
  b = f[2].to_i
  span = int_span(a, b, f[3])
  k = f[4].to_i
  seen = []
  case f[0]
  when "col_overlap", "col_range_cover"
    peer = int_span(k, f[5].to_i, f[6])
    if f[0] == "col_overlap"
      [span.overlap?(peer), peer.overlap?(span)]
    else
      span.cover?(peer)
    end
  when "col_reverse"
    result = span.reverse_each do |v|
      break :stopped if seen.size == k
      seen << v
    end
    [result.equal?(span), seen]
  when "col_stride"
    seq = span % k
    [seq.size, seq.to_a]
  when "col_extremes" then extrema(span, k)
  when "col_range_count"
    count = span.count { |v| seen << v; v > k }
    [count, seen]
  when "col_range_set" then span.to_set { |v| v % k }
  when "col_range_eq"
    floats = f[4] == "open" ? (a.to_f...b.to_f) : (a.to_f..b.to_f)
    [span == floats, span.eql?(floats)]
  end
end
