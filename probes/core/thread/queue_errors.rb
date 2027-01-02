# targets: Thread::Queue#freeze Thread::Queue#marshal_dump
q = Thread::Queue.new
q << 1
begin
  q.freeze
rescue TypeError => e
  p [:freeze, e.class, q.frozen?]
end
begin
  q.marshal_dump
rescue TypeError => e
  p [:dump, e.class, q.pop(true)]
end
