def writer_route(op, n)
  File.open(__FILE__, "r") do |io|
    v = n + 0.5
    result = case op
             when "method" then io.method(:pos=).call(v)
             when "safe" then (io&.pos = v)
             when "send" then io.send(:pos=, v)
             when "assign" then (io.pos = v)
             when "line_method" then io.method(:lineno=).call(v)
             when "line_safe" then (io&.lineno = v)
             when "line_send" then io.send(:lineno=, v)
             end
    [result, op.start_with?("line") ? io.lineno : io.pos]
  end
end

def nil_control(op, k)
  n = k == 0 ? nil : k
  case op
  when "return" then n.clamp((return :early if k == 0; 1..4))
  when "divide" then n.clamp((1 / k)..4)
  when "safe" then n&.clamp((1 / k)..4)
  end
end

def boolean_trace(op, flag, n)
  log = []
  result = case op
           when "and" then (log << :left; flag) && (log << :right; n)
           when "or" then (log << :left; flag) || (log << :right; n)
           when "safe" then (flag ? n : nil)&.+((log << :right; 1))
           end
  [result, log]
end

def unpack_rest(op, items)
  case op
  when "tail"
    x, *middle, z = items
    [x, middle, z]
  when "head"
    *start, last = items
    [start, last]
  when "nested"
    (a, *b), c = [items, items.size]
    [a, b, c]
  end
end

def ensure_flow(op, n, log)
  log << n
  return :returned if op == "return"
  raise "expected" if op == "raise"
  :normal
rescue RuntimeError
  :caught
ensure
  log << :ensure
end

def pattern_guard(op, items, limit)
  if op == "array"
    case items
    in [head, *tail] if head > limit then [head, tail]
    else :miss
    end
  else
    case {items: items}
    in {items: [first, *rest]} if first <= limit then [first, rest]
    else :miss
    end
  end
end

def run_request(f)
  op = f[1]
  case f[0]
  when "writer_route" then writer_route(op, f[2].to_i)
  when "nil_control" then nil_control(op, f[2].to_i)
  when "boolean_trace" then boolean_trace(op, f[2] == "1", f[3].to_i)
  when "unpack_rest" then unpack_rest(op, f[2].split(",").map(&:to_i))
  when "ensure_flow"
    log = []
    [ensure_flow(op, f[2].to_i, log), log]
  when "pattern_guard" then pattern_guard(op, f[2].split(",").map(&:to_i), f[3].to_i)
  end
end
