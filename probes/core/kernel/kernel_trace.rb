# targets: Kernel.set_trace_func
def traced_word
  :word
end
events = []
handler = proc { |event, file, line, name| events << event if name == :traced_word }
begin
  Kernel.set_trace_func(handler)
  traced_word
ensure
  Kernel.set_trace_func(nil)
end
traced_word
p [:events, events]
begin
  Kernel.set_trace_func(false)
rescue TypeError => e
  p [:invalid, e.class]
end
