def enum_tally(a, b, bad)
  counts = {a => 4, b => bad ? nil : 2}
  result = [a, b, a + 1].each.tally(counts)
  [result.equal?(counts), counts.to_a]
rescue TypeError
  [:invalid, counts.to_a]
end

def enum_partition(xs, stop)
  log = []
  result = xs.each.partition do |x|
    break :stopped if log.size == stop
    log << x
    x.odd?
  end
  [result, log]
end

def enum_pairs(xs, bad)
  seen = []
  h = xs.each.to_h do |x|
    seen << x
    seen.size == bad ? [x] : [x % 3, x]
  end
  [h.to_a, seen]
rescue ArgumentError
  [:bad_pair, seen]
end

def enum_limit(xs, n)
  taken = begin
    xs.each.take(n)
  rescue ArgumentError
    :invalid
  end
  dropped = begin
    xs.each.drop(n)
  rescue ArgumentError
    :invalid
  end
  [taken, dropped]
end

def run_request(f)
  xs = f[1].split(",").map(&:to_i)
  k = f.size > 2 ? f[2].to_i : 0
  case f[0]
  when "col_tally" then enum_tally(f[1].to_i, k, f[3] == "bad")
  when "col_partition" then enum_partition(xs, k)
  when "col_grep"
    range = k..f[3].to_i
    seen = []
    hit = xs.each.grep(range) { |x| seen << x; x * 10 }
    miss = xs.each.grep_v(range) { |x| seen << x; -x }
    [hit, miss, seen]
  when "col_memo"
    memo = []
    result = xs.each.each_with_object(memo) do |x, acc|
      break :stopped if acc.size == k
      acc << x * 2
    end
    [result.equal?(memo), memo]
  when "col_sum" then xs.each.sum(k) { |x| x * x }
  when "col_inject"
    log = []
    reduced = xs.each.inject { |acc, x| log << [acc, x]; acc - x }
    [reduced, log]
  when "col_to_hash" then enum_pairs(xs, k)
  when "col_limit" then enum_limit(xs, k)
  end
end
