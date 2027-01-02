# targets: Date._httpdate Date._iso8601 Date._jisx0301 Date._parse Date._rfc2822 Date._rfc3339 Date._rfc822 Date._strptime Date._xmlschema
require "date"
["Sun, 06 Nov 1994 08:49:37 GMT", "not-a-date"].each do |s|
  p [:httpdate, s, Date._httpdate(s)]
end
["2024-02-29T23:59:59.125+05:30", "not-a-date"].each do |s|
  p [:iso8601, s, Date._iso8601(s)]
end
["R01.05.01T13:14:15+09:00", "not-a-date"].each do |s|
  p [:jisx0301, s, Date._jisx0301(s)]
end
["29 Feb 2024 15:00:00 -0300", "not-a-date"].each do |s|
  p [:parse, s, Date._parse(s)]
end
["Sun, 06 Nov 1994 08:49:37 +0000", "not-a-date"].each do |s|
  p [:rfc2822, s, Date._rfc2822(s)]
end
["2024-02-29T23:59:59.125-02:00", "not-a-date"].each do |s|
  p [:rfc3339, s, Date._rfc3339(s)]
end
["Sun, 06 Nov 94 08:49:37 +0000", "not-a-date"].each do |s|
  p [:rfc822, s, Date._rfc822(s)]
end
["2024 060 08:09:10 -0230", "not-a-date"].each do |s|
  p [:strptime, s, Date._strptime(s, "%Y %j %T %z")]
end
["2024-02-29T01:02:03Z", "not-a-date"].each do |s|
  p [:xmlschema, s, Date._xmlschema(s)]
end
