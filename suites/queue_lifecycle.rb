def trace(family, op, a, b, k)
  q = Thread::Queue.new
  q.push(a)
  q << b
  log = [q.closed?, q.size, q.close.equal?(q), q.closed?]
  log << q.pop(true) << q.size << q.pop(true) << q.empty?
  begin
    log << q.pop(true)
  rescue StandardError => error
    log << error.class.name
  end
  begin
    result = case op
             when "push" then q.push(k)
             when "enq" then q.enq(k)
             when "append" then q << k
             end
    log << result.equal?(q)
  rescue StandardError => error
    log << error.class.name
  end
  [log, q.closed?, q.size, q.empty?]
end
