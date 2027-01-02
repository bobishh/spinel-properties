# targets: DEBUGGER__::CallTracer#setup DEBUGGER__::CallTracer#skip_with_pattern? DEBUGGER__::ExceptionTracer#setup DEBUGGER__::ExceptionTracer#skip_with_pattern? DEBUGGER__::LineTracer#setup DEBUGGER__::ObjectTracer#colorized_obj_inspect DEBUGGER__::ObjectTracer#description DEBUGGER__::ObjectTracer#setup DEBUGGER__::Session#add_tracer DEBUGGER__::Tracer#colorize DEBUGGER__::Tracer#description DEBUGGER__::Tracer#disable DEBUGGER__::Tracer#enable DEBUGGER__::Tracer#enabled? DEBUGGER__::Tracer#header DEBUGGER__::Tracer#key DEBUGGER__::Tracer#minfo DEBUGGER__::Tracer#out DEBUGGER__::Tracer#skip? DEBUGGER__::Tracer#skip_with_pattern? DEBUGGER__::Tracer#to_s DEBUGGER__::Tracer#type
require "debug/session"
require "stringio"
raise "debugger already started" if defined?(DEBUGGER__::SESSION)
d = DEBUGGER__
out = StringIO.new
s = d::Session.allocate
s.instance_variable_set(:@ui, out)
s.instance_variable_set(:@tracers, {})
client = d::ThreadClient.new(2, Queue.new, Queue.new)
client.mark_as_management
Thread.current.debug_thread_client = client
item = Struct.new(:path, :lineno, :event, :defined_class, :method_id, :raised_exception)
event = item.new("example.rb", 4, :call, Array, :size, RuntimeError.new("fixture"))
[d::LineTracer, d::CallTracer, d::ExceptionTracer, d::ObjectTracer].each do |kind|
  args = kind == d::ObjectTracer ? [event.object_id, "fixture"] : []
  tracer = kind.new(out, *args, pattern: "size|fixture")
  begin
    s.add_tracer(tracer)
    tracer.disable
    tracer.setup
    tracer.enable
    p tracer.header(2)
    p [tracer.type, tracer.key.first, tracer.description, tracer.enabled?, tracer.skip?(event),
       tracer.skip_with_pattern?(event), tracer.minfo(event), tracer.colorize("sample", [:GREEN])]
    tracer.out(event, " message", 3)
    p tracer.colorized_obj_inspect if kind == d::ObjectTracer
  ensure
    tracer.disable
  end
  p [tracer.to_s, tracer.enabled?]
end
p out.string.lines.map(&:chomp)
