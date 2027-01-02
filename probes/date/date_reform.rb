# targets: Date#ajd Date#amjd Date#day_fraction Date#england Date#gregorian Date#italy Date#julian Date#ld Date#mjd Date#new_start Date#start
require "date"
[Date.new(1582, 10, 4), Date.new(1752, 9, 14), Date.new(2000, 1, 1)].each do |d|
  p [:counts, d.to_s, d.ajd, d.amjd, d.mjd, d.ld, d.day_fraction]
  p [:reform, d.start, d.italy.to_s, d.england.to_s, d.julian.to_s, d.gregorian.to_s]
  p [:british, d.new_start(Date::ENGLAND).to_s, d.new_start(Date::ENGLAND).start]
end
