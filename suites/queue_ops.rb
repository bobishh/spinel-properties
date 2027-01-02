
def run_request(f)
  a = f[1].to_i
  b = f[2].to_i
  n = f[3].to_i
  q = Thread::Queue.new
  case f[0]
  when "fifo_push"
    [q.push(a).equal?(q),q.enq(b).equal?(q),(q<<a).equal?(q),q.size,q.length]
  when "fifo_shift"
    q<<a<<b<<n
    [q.pop(true),q.deq(true),q.shift(true),q.empty?]
  when "fifo_reset"
    q<<a<<b
    [q.clear.equal?(q),q.empty?,q.num_waiting]
  when "fifo_empty"
    q.pop(true)
  when "fifo_end"
    q<<a
    [q.close.equal?(q),q.closed?,q.pop(true),q.close.equal?(q)]
  when "fifo_reject"
    q.close
    q.push(a)
  end

end
