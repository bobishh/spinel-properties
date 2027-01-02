# targets: DateTime.commercial DateTime.jd DateTime.ordinal DateTime#to_s DateTime#strftime
require "date"
a = DateTime.commercial(2020, 53, 5, 1, 2, 3, "+02:00")
b = DateTime.ordinal(2021, 1, 1, 2, 3, "+02:00")
c = DateTime.jd(b.jd, 1, 2, 3, "+02:00")
p [:clock, a.to_s, b.to_s, c.to_s, a == b, b == c]
p [:format, a.strftime("%F %T %:z %G-W%V-%u")]
begin
  p [:invalid, DateTime.ordinal(2021, 366).to_s]
rescue Date::Error => e
  p [:invalid, e.class]
end
