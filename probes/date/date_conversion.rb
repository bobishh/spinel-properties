# targets: Date#to_date Date#to_datetime Date#to_time DateTime#to_datetime DateTime#to_time Time#to_date Time#to_datetime Time#to_time
require "date"
d = Date.new(2000, 2, 29)
p [:date, d.to_date.equal?(d), d.to_datetime.to_s, d.to_time.strftime("%F %T")]
dt = DateTime.new(2020, 1, 1, 0, 30, 0, "+05:30")
p [:datetime, dt.to_datetime.equal?(dt), dt.to_time.getutc.strftime("%F %T")]
t = Time.gm(1999, 12, 31, 23, 59, 59)
p [:time, t.to_date.to_s, t.to_datetime.to_s, t.to_time == t]
