# targets: Date.today DateTime.now Time.now
require "date"
today = Date.today
p [:date, today.class, Date.valid_date?(today.year, today.month, today.day)]
now = DateTime.now
p [:datetime, now.class, now.hour.between?(0, 23), now.sec_fraction >= 0, now.sec_fraction < 1]
instant = Time.now
p [:time, instant.class, instant.nsec.between?(0, 999999999), instant.getutc == instant]
