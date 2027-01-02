# targets: Time#asctime Time#ctime Time#inspect Time#iso8601 Time#to_s Time#xmlschema Time#httpdate Time#rfc2822 Time#rfc822 Time.zone_offset
require "time"
[Time.gm(2001, 2, 3), Time.new(2020, 1, 1, 1, 2, 3.25, "+05:30")].each do |t|
  p [:clock, t.asctime, t.ctime, t.inspect, t.to_s]
  p [:formats, t.iso8601(3), t.xmlschema(2), t.httpdate, t.rfc2822, t.rfc822]
end
["Z", "GMT", "-0330", "+05:45", "no-such-zone"].each { |z| p [:zone, z, Time.zone_offset(z, 2020)] }
