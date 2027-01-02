# targets: Date.civil Date.gregorian_leap? Date.julian_leap? Date#leap? Date#mon Date#mday Date#to_s Date#inspect Date#infinite?
require "date"
[1600, 1700, 1900, 2000, 2023, 2024].each do |year|
  last = Date.civil(year, 2, -1)
  p [:year, year, Date.gregorian_leap?(year), Date.julian_leap?(year), last.leap?, last.mon, last.mday, last.infinite?]
  begin
    day = Date.civil(year, 2, 29)
    p [:february, day.to_s, day.inspect]
  rescue Date::Error => e
    p [:february, e.class]
  end
end
