
def run_request(f)
  s = f[1].to_i
  b = f[2].to_i
  n = f[3].to_i
  t = Time.at(s,b,:nsec).utc
  case f[0]
  when "clock_calendar"
    [t.year,t.mon,t.mday,t.wday,t.yday]
  when "clock_time"
    [t.hour,t.min,t.sec,t.usec,t.nsec]
  when "clock_days"
    [t.monday?,t.tuesday?,t.wednesday?,t.thursday?,t.friday?,t.saturday?,t.sunday?]
  when "clock_fraction"
    [t.to_r,t.subsec,t.to_i]
  when "clock_round"
    [t.round(n),t.floor(n),t.ceil(n)]
  when "clock_to_a"
    v = t.to_a
    [v,Time.utc(*v)]
  when "clock_zone"
    l = t.getlocal(n * 1800)
    [l,l.zone,l.dst?,l.gmt?,l.gmtoff,t]
  when "clock_offset"
    l = t.localtime(n * 3600)
    [l.equal?(t),l.hour,l.getutc,l.gmtime.equal?(l)]
  when "clock_delta"
    u = t + n * 0.125
    [u,u-t,u <=> t]
  when "clock_text"
    t.strftime("%G-W%V-%u %F %T.%9N %z %s")
  when "clock_at"
    [Time.at(s,b,:millisecond).utc,Time.at(s,b,:microsecond).utc,Time.at(s,b,:nanosecond).utc]
  end

end
