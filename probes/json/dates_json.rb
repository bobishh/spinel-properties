# targets: Date#as_json Date#to_json Date.json_create DateTime#as_json DateTime#to_json DateTime.json_create Time#as_json Time#to_json Time.json_create
require "json/add/core"
d = Date.new(2024, 2, 29)
p [:date, d.as_json, d.to_json, Date.json_create(d.as_json) == d]
dt = DateTime.new(2021, 1, 1, 1, 2, 3, "+05:30")
p [:datetime, dt.as_json, dt.to_json, DateTime.json_create(dt.as_json) == dt]
t = Time.gm(1999, 12, 31, 23, 59, 59, 123456)
p [:time, t.as_json, t.to_json, Time.json_create(t.as_json) == t]
