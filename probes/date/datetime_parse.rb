# targets: DateTime.httpdate DateTime.iso8601 DateTime.jisx0301 DateTime.parse DateTime.rfc2822 DateTime.rfc3339 DateTime.rfc822 DateTime.strptime DateTime.xmlschema
require "date"
["Sun, 06 Nov 1994 08:49:37 GMT", "not-a-date"].each do |s|
  begin
    p [:httpdate, s, DateTime.httpdate(s).to_s]
  rescue ArgumentError => e
    p [:httpdate, s, e.class]
  end
end
["2024-02-29T23:59:59.125+05:30", "not-a-date"].each do |s|
  begin
    p [:iso8601, s, DateTime.iso8601(s).to_s]
  rescue ArgumentError => e
    p [:iso8601, s, e.class]
  end
end
["R01.05.01T13:14:15+09:00", "not-a-date"].each do |s|
  begin
    p [:jisx0301, s, DateTime.jisx0301(s).to_s]
  rescue ArgumentError => e
    p [:jisx0301, s, e.class]
  end
end
["29 Feb 2024 15:00:00 -0300", "not-a-date"].each do |s|
  begin
    p [:parse, s, DateTime.parse(s).to_s]
  rescue ArgumentError => e
    p [:parse, s, e.class]
  end
end
["Sun, 06 Nov 1994 08:49:37 +0000", "not-a-date"].each do |s|
  begin
    p [:rfc2822, s, DateTime.rfc2822(s).to_s]
  rescue ArgumentError => e
    p [:rfc2822, s, e.class]
  end
end
["2024-02-29T23:59:59.125-02:00", "not-a-date"].each do |s|
  begin
    p [:rfc3339, s, DateTime.rfc3339(s).to_s]
  rescue ArgumentError => e
    p [:rfc3339, s, e.class]
  end
end
["Sun, 06 Nov 94 08:49:37 +0000", "not-a-date"].each do |s|
  begin
    p [:rfc822, s, DateTime.rfc822(s).to_s]
  rescue ArgumentError => e
    p [:rfc822, s, e.class]
  end
end
["2024 060 08:09:10 -0230", "not-a-date"].each do |s|
  begin
    p [:strptime, s, DateTime.strptime(s, "%Y %j %T %z").to_s]
  rescue ArgumentError => e
    p [:strptime, s, e.class]
  end
end
["2024-02-29T01:02:03Z", "not-a-date"].each do |s|
  begin
    p [:xmlschema, s, DateTime.xmlschema(s).to_s]
  rescue ArgumentError => e
    p [:xmlschema, s, e.class]
  end
end
