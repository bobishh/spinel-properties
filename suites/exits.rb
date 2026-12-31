def guarded(op, a, b, log)
  begin
    log << :body
    raise ArgumentError if op == "both" || op == "raise"
    return a
  ensure
    log << :inner
    return b if op == "return" || op == "raise"
    raise TypeError if op == "both"
  end
ensure
  log << :outer
end

def trace(family, op, a, b, k)
  log = []
  value = begin
    case family
    when "ensure_priority" then guarded(op, a, b, log)
    when "retry_limit"
      count = 0
      limit = op == "twice" ? 2 : (op == "once" ? 1 : 0)
      begin
        count += 1
        log << count
        raise ArgumentError if count <= limit
        a + count
      rescue ArgumentError
        retry
      ensure
        log << :ensure
      end
    when "rescue_select"
      begin
        raise ArgumentError if op == "argument"
        raise RuntimeError if op == "runtime"
        a / (op == "zero" ? 0 : 1)
      rescue ArgumentError, ZeroDivisionError => err
        log << :first
        err.class.name.to_sym
      rescue StandardError
        log << :last
        :other
      else
        log << :else
        b
      end
    when "loop_control"
      repeated = false
      [a, b, k].map do |x|
        log << x
        next x + 1 if op == "next"
        break x if op == "break"
        if !repeated
          repeated = true
          redo
        end
        x
      end
    when "transfer"
      catch(:outer) do
        begin
          throw :absent, b if op == "missed"
          throw :outer, a if op == "caught"
          catch(:inner) { throw :outer, a + k }
        ensure
          log << :unwind
        end
      end
    end
  rescue StandardError => e
    e.class.name.to_sym
  end
  [value, log]
end
