def nested_yield(log)
  log << :enter
  value = yield
  log << :resume
  value
ensure
  log << :outer
end

def yield_seen(a)
  [defined?(yield)&.to_sym, block_given?, block_given? ? yield(a) : nil]
end

def relay_block(a, &blk)
  yield_seen(a, &blk)
end

def run_request(fields)
  family, op = fields[0], fields[1]
  a, b = fields[2].to_i, fields[3].to_i
  log = []
  case family
  when "rescue_identity"
    begin
      raise ArgumentError, a.to_s
    rescue ArgumentError => first
      begin
        raise TypeError, b.to_s, cause: nil if op == "none"
        raise TypeError, b.to_s
      rescue TypeError => second
        [second.cause.equal?(first), second.cause&.message, second.message]
      end
    end
  when "rescue_context"
    begin
      raise ArgumentError, a.to_s
    rescue ArgumentError => outer
      begin
        raise TypeError, b.to_s
      rescue TypeError => inner
        log << $!.equal?(inner) << $!.message
      end
      log << $!.equal?(outer) << $!.message
    end
    [log, $!.nil?]
  when "rescue_target"
    detail = a
    begin
      raise ArgumentError, b.to_s if op == "raise"
      log << :ok
    rescue ArgumentError => detail
      log << detail.message
    ensure
      log << detail.nil?
    end
    [log, detail.is_a?(ArgumentError) ? detail.message : detail]
  when "yield_escape"
    result = nested_yield(log) do
      begin
        log << a
        break b if op == "break"
        next a + b
      ensure
        log << :inner
      end
    end
    [result, log]
  when "uncaught_payload"
    begin
      catch(:present) { throw(op == "found" ? :present : :missing, [a, b]) }
    rescue UncaughtThrowError => e
      [e.tag, e.value]
    end
  when "defined_yield"
    case op
    when "block" then relay_block(a) { |x| x - b }
    when "nil" then relay_block(a, &nil)
    else relay_block(a)
    end
  end
end
