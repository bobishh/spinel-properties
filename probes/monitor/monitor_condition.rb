# targets: Monitor#new_cond Monitor#wait_for_cond MonitorMixin::ConditionVariable#broadcast MonitorMixin::ConditionVariable#signal MonitorMixin::ConditionVariable#wait MonitorMixin::ConditionVariable#wait_until MonitorMixin::ConditionVariable#wait_while
require "monitor"
m = Monitor.new
cv = m.new_cond
begin
  cv.signal
rescue ThreadError => e
  p [:outside, e.class]
end
m.synchronize do
  p [:empty, cv.signal.class, cv.broadcast.class]
  p [:immediate, cv.wait_while { false }, cv.wait_until { true }]
  p [:timeout, cv.wait(0), m.mon_owned?]
  p [:direct, m.wait_for_cond(Thread::ConditionVariable.new, 0), m.mon_owned?]
end
p [:released, m.mon_locked?]
