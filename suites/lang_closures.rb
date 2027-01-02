def local_exit(op, a, b, log)
  step = op == "lambda" ? -> { return a } : proc { return a }
  value = step.call
  log << :after
  value + b
ensure
  log << :done
end

def later_exit(a)
  proc { |b| return a + b }
end

def run_request(fields)
  family, op = fields[0], fields[1]
  a, b = fields[2].to_i, fields[3].to_i
  log = []
  case family
  when "lambda_return"
    [local_exit(op, a, b, log), log]
  when "escaped_return"
    f = later_exit(a)
    begin
      op == "call" ? f.call(b) : f[b]
    rescue LocalJumpError => e
      [e.reason, e.exit_value]
    end
  when "curry_split"
    f = ->(x, y, z) { [x + y, y - z] }.curry
    partial = f.call(a)
    if op == "together"
      [partial.call(b, a), partial.call(a, b)]
    else
      pair = partial.call(b)
      [pair.call(a), pair.call(b)]
    end
  when "proc_chain"
    outer = ->(n, &blk) { log << :outer; blk ? blk.call(n + a) : n + a }
    inner = ->(n, &blk) { log << :inner; blk ? blk.call(n - b) : n - b }
    f = op == "right" ? outer >> inner : outer << inner
    [f.call(a) { |n| log << :block; n * 2 }, log]
  when "proc_signature"
    f = if op == "lambda"
          ->(x, y = b, *tail, z:) { [x, y, tail, z] }
        else
          proc { |x, y = b, *tail, z:| [x, y, tail, z] }
        end
    [f.parameters, f.arity, f.lambda?, f.call(a, z: b)]
  when "symbol_proc"
    case op
    when "args" then :divmod.to_proc.call(a, b)
    when "block" then :map.to_proc.call([a, b]) { |n| n - b }
    else :+.to_proc.call(a, b)
    end
  end
end
