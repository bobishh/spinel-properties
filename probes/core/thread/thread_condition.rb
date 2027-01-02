# targets: Thread::ConditionVariable#broadcast Thread::ConditionVariable#signal Thread::ConditionVariable#wait Thread::ConditionVariable#marshal_dump
m = Thread::Mutex.new
cv = Thread::ConditionVariable.new
p [:empty, cv.broadcast.equal?(cv), cv.signal.equal?(cv)]
m.synchronize do
  p [:timeout, cv.wait(m, 0).equal?(cv), m.owned?]
end
begin
  cv.wait(m, 0)
rescue ThreadError => e
  p [:unlocked, e.class]
end
begin
  cv.marshal_dump
rescue TypeError => e
  p [:unsupported, e.class]
end
