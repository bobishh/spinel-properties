# targets: Date#asctime Date#ctime Date#httpdate Date#jisx0301 Date#rfc2822 Date#rfc3339 Date#rfc822 Date#xmlschema
require "date"
[Date.new(2019, 4, 30), Date.new(2019, 5, 1), Date.new(2000, 2, 29)].each do |d|
  p [:date, d.asctime, d.ctime, d.httpdate, d.jisx0301]
  p [:standard, d.rfc2822, d.rfc3339, d.rfc822, d.xmlschema]
end
