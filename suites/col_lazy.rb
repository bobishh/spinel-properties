def run_request(f)
  xs = f[1].split(",").map(&:to_i)
  k = f[2].to_i
  log = []
  case f[0]
  when "col_lflat"
    expansion = xs.lazy.flat_map { |v| log << v; v.odd? ? [v, -v] : [] }
    [expansion.take(k).force, log]
  when "col_luniq"
    keyed = xs.lazy.uniq { |v| log << v; v % k }
    [keyed.force, keyed.force, log]
  when "col_lzip"
    peer = f[2].split(",").map(&:to_i)
    pairs = xs.lazy.zip(peer)
    peer << f[3].to_i
    pairs.force
  when "col_ltake"
    prefix = xs.lazy.take_while { |v| log << v; v < k }
    [prefix.force, log]
  when "col_ldrop"
    tail = xs.lazy.drop_while { |v| log << v; v < k }
    [tail.force, log]
  when "col_lfilter"
    chosen = xs.lazy.filter_map do |v|
      log << v
      v.even? ? v : (v < 0 ? nil : false)
    end
    [chosen.take(k).force, log]
  when "col_lindex"
    indexed = xs.lazy.with_index(k)
    xs << f[3].to_i
    indexed.force
  when "col_lgrep"
    excluded = xs.lazy.grep_v(k..f[3].to_i) { |v| log << v; v + 1 }
    [log.size, excluded.force, log]
  end
end
