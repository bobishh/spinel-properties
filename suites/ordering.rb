def trace(family, op, a, b, k)
  log = []
  xs = [a, b, k, a + k]
  case family
  when "sort_trace"
    result = begin
      case op
      when "sort" then xs.sort_by { |x| log << x; -x }
      when "minmax" then xs.minmax_by { |x| log << x; x.abs }
      when "min" then xs.min_by { |x| log << x; x.abs }
      when "max" then xs.max_by { |x| log << x; x.abs }
      when "fail" then xs.sort_by { |x| log << x; raise "stop" if log.size == 2; x }
      end
    rescue RuntimeError
      :raised
    end
    [result, log, xs]
  when "array_axes"
    second = xs.take(k % 4)
    begin
      case op
      when "flatten" then [xs, second].flatten(k % 2)
      when "transpose" then [[a, b], second].transpose
      when "product" then [a, b].product(second)
      when "zip" then [a, b].zip(second)
      end
    rescue IndexError
      [:unequal]
    end
  when "lazy_trace"
    n = k % 5
    result = case op
             when "map" then xs.lazy.map { |x| log << x; x + a }.take(n).force
             when "filter" then xs.lazy.select { |x| log << x; x.odd? }.take(n).force
             when "drop" then xs.lazy.map { |x| log << x; x }.drop(n).take(1).force
             end
    [result, log]
  when "predicate_trace"
    answer = case op
             when "any" then xs.any? { |x| log << x; x > 0 }
             when "all" then xs.all? { |x| log << x; x > 0 }
             when "none" then xs.none? { |x| log << x; x > 0 }
             when "one" then xs.one? { |x| log << x; x > 0 }
             end
    [answer, log]
  when "range_time"
    start = Time.at(a)
    stop = Time.at(b)
    span = k.even? ? (start..stop) : (start...stop)
    value = Time.at([a, b, a + 1, b - 1][k / 2])
    case op
    when "member" then [span.include?(value), span.member?(value)]
    when "cover" then [span.cover?(value)]
    when "last" then [span.first.to_i, span.last.to_i, span.exclude_end?]
    end
  end
end
