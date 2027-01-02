# targets: DateTime#iso8601 DateTime#jisx0301 DateTime#rfc3339 DateTime#xmlschema
require "date"
t = DateTime.new(2019, 5, 1, 0, 1, Rational(5, 4), "+09:00")
[0, 1, 3].each do |digits|
  p [:format, digits, t.iso8601(digits), t.jisx0301(digits), t.rfc3339(digits), t.xmlschema(digits)]
end
