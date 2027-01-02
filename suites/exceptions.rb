
def run_request(f)
  a = f[1].to_i
  b = f[2].to_i
  n = f[3].to_i
  s = a.to_s
  e = RuntimeError.new(s)
  case f[0]
  when "err_copy"
    other=e.exception(s)
    [e.exception.equal?(e),other.equal?(e),other.message,e.message]
  when "err_trace"
    a=e.set_backtrace([s,"b"])
    [a,e.backtrace,e.set_backtrace(nil),e.backtrace]
  when "err_equal"
    x=RuntimeError.new(s)
    a=e==x
    x.set_backtrace(["b"])
    [a,e==x,e.to_s]
  when "err_key"
    begin
    {}.fetch(s)
    rescue KeyError => ex
    [ex.key,ex.receiver]
    end
  when "err_method"
    begin
    n.map_absent(s,n)
    rescue NoMethodError => ex
    [ex.name,ex.receiver,ex.args,ex.private_call?]
    end
  when "err_cause"
    begin
    raise e
    rescue RuntimeError
    begin
    raise ArgumentError,s
    rescue ArgumentError => ex
    [ex.cause.equal?(e),ex.cause.message]
    end
    end
  when "err_stop"
    q=[n].each
    q.next
    begin
    q.next
    rescue StopIteration => ex
    ex.result
    end
  end

end
