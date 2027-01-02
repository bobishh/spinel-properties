# targets: TracePoint.new TracePoint#binding TracePoint#callee_id TracePoint#defined_class TracePoint#disable TracePoint#enable TracePoint#enabled? TracePoint#event TracePoint#inspect TracePoint#lineno TracePoint#method_id TracePoint#parameters TracePoint#path TracePoint#raised_exception TracePoint#return_value TracePoint#self TracePoint.stat
class TraceScope
  def increment(value)
    raise ArgumentError, "negative" if value < 0
    value + 1
  end
  alias advance increment
end
s = TraceScope.new
events = []
tracer = TracePoint.new(:call, :raise, :return) do |point|
  next unless point.defined_class == TraceScope
  next unless point.method_id == :increment
  events << [point.event, point.callee_id, point.self.equal?(s), point.path == __FILE__, point.lineno > 0]
  case point.event
  when :call
    events << [point.parameters, point.binding.local_variable_get(:value), point.inspect.include?("increment")]
  when :raise
    events << point.raised_exception.class
  when :return
    events << point.return_value
  end
end
p [:init, tracer.enabled?, TracePoint.stat.class]
begin
  tracer.enable(target: s.method(:increment))
  s.advance(1)
  s.increment(-1)
rescue ArgumentError => e
  p [:raised, e.message]
ensure
  tracer.disable
end
p [:events, events, tracer.enabled?]
