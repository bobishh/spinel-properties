# targets: Date#marshal_dump Date#marshal_load Date._load
require "date"
[Date.new(2000, 2, 29), Date.new(1582, 10, 4)].each do |d|
  parts = d.marshal_dump
  copy = Date.allocate
  copy.marshal_load(parts)
  p [:load, parts, copy == d, Date._load(Marshal.dump(parts)) == d]
end
begin
  p [:invalid, Date.allocate.marshal_load([])]
rescue TypeError => e
  p [:invalid, e.class]
end
