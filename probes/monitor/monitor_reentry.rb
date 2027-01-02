# targets: Monitor#enter Monitor#exit Monitor#mon_check_owner Monitor#mon_enter Monitor#mon_exit Monitor#mon_locked? Monitor#mon_owned? Monitor#mon_synchronize Monitor#mon_try_enter Monitor#synchronize Monitor#try_enter Monitor#try_mon_enter
require "monitor"
m = Monitor.new
p [:idle, m.mon_locked?, m.mon_owned?]
begin
  m.mon_check_owner
rescue ThreadError => e
  p [:wrong_owner, e.class]
end
m.enter
m.mon_enter
p [:nested, m.mon_owned?, m.mon_check_owner, m.try_enter, m.mon_try_enter, m.try_mon_enter]
3.times { m.exit }
m.mon_exit
p [:held, m.mon_locked?]
m.exit
begin
  m.synchronize { m.mon_synchronize { raise "stop" } }
rescue RuntimeError => e
  p [:cleanup, e.message, m.mon_owned?, m.mon_locked?]
end
