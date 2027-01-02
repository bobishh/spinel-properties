# targets: Thread#set_trace_func Thread#add_trace_func
def traced_increment(n)
  n + 1
end
worker = Thread.new do
  t = Thread.current
  a = []
  b = []
  first = proc { |event, file, line, method| a << event if event == "call" && method == :traced_increment }
  second = proc { |event, file, line, method| b << event if event == "call" && method == :traced_increment }
  begin
    t.set_trace_func(first)
    traced_increment(1)
    t.add_trace_func(second)
    traced_increment(2)
  ensure
    t.set_trace_func(nil)
  end
  traced_increment(3)
  [a, b]
end
p [:events, worker.value]
begin
  Thread.current.add_trace_func(nil)
rescue TypeError => e
  p [:invalid, e.class]
end
