# targets: Time.local Time.mktime Time.gm
[1, 28, 29, 30].each do |day|
  local = Time.local(2024, 2, day, 12)
  alias_time = Time.mktime(2024, 2, day, 12)
  p [:local, day, local.strftime("%F %T"), local == alias_time, Time.gm(2024, 2, day, 12).strftime("%F %T")]
end
begin
  p [:invalid, Time.local(2024, 13, 1).month]
rescue ArgumentError => e
  p [:invalid, e.class]
end
