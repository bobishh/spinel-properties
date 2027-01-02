def edit_keep(xs, stop)
  seen = []
  result = xs.keep_if do |x|
    break :stopped if seen.size == stop
    seen << x
    x.odd?
  end
  [result.equal?(xs), seen, xs]
end

def edit_map(xs, stop)
  seen = []
  begin
    xs.map! do |x|
      raise "stop" if seen.size == stop
      seen << x
      x + 10
    end
    [:done, seen, xs]
  rescue RuntimeError
    [:raised, seen, xs]
  end
end

def run_request(f)
  xs = f[1].split(",").map(&:to_i)
  original = xs
  k = f[2].to_i
  case f[0]
  when "col_insert"
    r = xs.insert(k, f[3].to_i)
    [r.equal?(xs), original]
  when "col_erase"
    r = xs.delete_at(k)
    [r, original]
  when "col_splice"
    xs[k, f[3].to_i] = xs
    original
  when "col_keep" then edit_keep(xs, k)
  when "col_map_exit" then edit_map(xs, k)
  when "col_uniq_key"
    kept = xs.uniq! { |v| v % k }
    [kept.nil?, kept.equal?(xs), original]
  when "col_compact"
    mixed = [false, 0, *xs, f[2] == "nil" ? nil : false]
    [mixed.compact!.nil?, mixed]
  when "col_flatten"
    nested = [0, [xs], [[1]]]
    [nested.flatten!(k).nil?, nested]
  end
rescue IndexError
  [:index_error, original]
end
