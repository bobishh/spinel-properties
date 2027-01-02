class CollectionIndex
  def initialize(n, bad, log)
    @n = n
    @bad = bad
    @log = log
  end

  def to_int
    @log << :convert
    @bad ? "invalid" : @n
  end
end

def array_at(xs, k, bad)
  log = []
  index = CollectionIndex.new(k, bad, log)
  [xs.at(index), log]
rescue TypeError
  [:invalid, log]
end

def array_zip(xs, ys, zs, stop)
  rows = []
  answer = xs.zip(ys, zs) do |row|
    break :stopped if rows.size == stop
    rows << row
  end
  [answer, rows, xs]
end

def run_request(f)
  xs = f[1].split(",").map(&:to_i)
  case f[0]
  when "col_union", "col_except", "col_intersection", "col_zip"
    ys = f[2].split(",").map(&:to_i)
    zs = f[3].split(",").map(&:to_i)
    case f[0]
    when "col_union" then xs.union(ys, zs)
    when "col_except" then xs.difference(ys, zs)
    when "col_intersection" then [xs.intersect?(ys), xs.intersection(ys, zs)]
    when "col_zip" then array_zip(xs, ys, zs, f[4].to_i)
    end
  when "col_assoc"
    a = f[1].to_i
    b = f[2].to_i
    key = f[3].to_i
    rows = [[], [a], [b, a], [a, b], [b, b]]
    [rows.assoc(key), rows.rassoc(key)]
  when "col_fetch"
    log = []
    i = f[2].to_i
    values = xs.fetch_values(i, f[3].to_i, i) { |index| log << index; index + 20 }
    [values, log]
  when "col_rindex"
    seen = []
    idx = xs.rindex { |x| seen << x; x == f[2].to_i }
    [idx, seen]
  when "col_index_int" then array_at(xs, f[2].to_i, f[3] == "bad")
  end
end
