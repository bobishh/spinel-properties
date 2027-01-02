# targets: MonitorMixin#mon_enter MonitorMixin#mon_exit MonitorMixin#mon_locked? MonitorMixin#mon_owned? MonitorMixin#mon_synchronize MonitorMixin#mon_try_enter MonitorMixin#new_cond MonitorMixin#synchronize MonitorMixin#try_mon_enter MonitorMixin.extend_object
require "monitor"
m = Object.new
MonitorMixin.extend_object(m)
p [:before, m.mon_locked?, m.mon_owned?, m.new_cond.class]
m.mon_enter
p [:entered, m.mon_try_enter, m.try_mon_enter, m.mon_owned?]
3.times { m.mon_exit }
p [:nested, m.synchronize { m.mon_synchronize { m.mon_owned? } }, m.mon_locked?]
begin
  m.mon_exit
rescue ThreadError => e
  p [:unowned, e.class]
end
