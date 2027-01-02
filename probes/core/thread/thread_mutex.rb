# targets: Thread::Mutex#lock Thread::Mutex#locked? Thread::Mutex#owned? Thread::Mutex#sleep Thread::Mutex#synchronize Thread::Mutex#try_lock Thread::Mutex#unlock
m = Thread::Mutex.new
p [:idle, m.locked?, m.owned?]
p [:lock, m.lock.equal?(m), m.owned?, m.try_lock]
m.sleep(0)
p [:woken, m.owned?, m.unlock.equal?(m)]
begin
  m.synchronize { raise "stop" }
rescue RuntimeError => e
  p [:cleanup, e.message, m.locked?, m.owned?]
end
begin
  m.unlock
rescue ThreadError => e
  p [:unowned, e.class]
end
