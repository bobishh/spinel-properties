# targets: Time.httpdate Time.iso8601 Time.parse Time.rfc2822 Time.rfc822 Time.strptime Time.xmlschema
require "time"
["Sun, 06 Nov 1994 08:49:37 GMT", "not-a-date"].each do |s|
  begin
    p [:httpdate, s, Time.httpdate(s).getutc.strftime("%F %T.%N")]
  rescue ArgumentError => e
    p [:httpdate, s, e.class]
  end
end
["2024-02-29T23:59:59.125+05:30", "not-a-date"].each do |s|
  begin
    p [:iso8601, s, Time.iso8601(s).getutc.strftime("%F %T.%N")]
  rescue ArgumentError => e
    p [:iso8601, s, e.class]
  end
end
["29 Feb 2024 15:00:00 -0300", "not-a-date"].each do |s|
  begin
    p [:parse, s, Time.parse(s).getutc.strftime("%F %T.%N")]
  rescue ArgumentError => e
    p [:parse, s, e.class]
  end
end
["Sun, 06 Nov 1994 08:49:37 +0000", "not-a-date"].each do |s|
  begin
    p [:rfc2822, s, Time.rfc2822(s).getutc.strftime("%F %T.%N")]
  rescue ArgumentError => e
    p [:rfc2822, s, e.class]
  end
end
["Sun, 06 Nov 94 08:49:37 +0000", "not-a-date"].each do |s|
  begin
    p [:rfc822, s, Time.rfc822(s).getutc.strftime("%F %T.%N")]
  rescue ArgumentError => e
    p [:rfc822, s, e.class]
  end
end
["2024 060 08:09:10 -0230", "not-a-date"].each do |s|
  begin
    p [:strptime, s, Time.strptime(s, "%Y %j %T %z").getutc.strftime("%F %T.%N")]
  rescue ArgumentError => e
    p [:strptime, s, e.class]
  end
end
["2024-02-29T01:02:03Z", "not-a-date"].each do |s|
  begin
    p [:xmlschema, s, Time.xmlschema(s).getutc.strftime("%F %T.%N")]
  rescue ArgumentError => e
    p [:xmlschema, s, e.class]
  end
end
