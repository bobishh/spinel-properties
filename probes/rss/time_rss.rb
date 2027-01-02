# targets: Time#w3cdtf Time.w3cdtf
require "rss"
["2001-02-03T04:05:06Z", "2020-02-29T23:59:59.5+02:00", "bad"].each do |s|
  begin
    p [:rss, s, Time.w3cdtf(s).w3cdtf]
  rescue ArgumentError => e
    p [:rss, s, e.class]
  end
end
