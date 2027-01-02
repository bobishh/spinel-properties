# targets: RSS::Maker::RSS09::Channel::SkipDays::Day#to_feed RSS::Maker::RSS09::Channel::SkipHours#to_feed RSS::Maker::RSS09::Channel::SkipHours::Hour#to_feed RSS::Maker::RSS09::Channel::Title#to_feed RSS::Maker::RSS09::Image#to_feed RSS::Maker::RSS09::Items#to_feed RSS::Maker::RSS09::Items::Item#to_feed RSS::Maker::RSS09::Items::Item::Authors#to_feed RSS::Maker::RSS09::Items::Item::Categories#to_feed RSS::Maker::RSS09::Items::Item::Content#to_feed RSS::Maker::RSS09::Items::Item::Contributors#to_feed RSS::Maker::RSS09::Items::Item::Description#to_feed RSS::Maker::RSS09::Items::Item::Enclosure#to_feed RSS::Maker::RSS09::Items::Item::Guid#to_feed RSS::Maker::RSS09::Items::Item::Links#to_feed
require "rss"
maker = RSS::Maker::RSS091.new
feed = RSS::Rss.new("0.91")
feed.channel = RSS::Rss::Channel.new
current = RSS::Rss::Channel::SkipDays.new
x = RSS::Maker::RSS091::Channel::SkipDays::Day.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS091.new
feed = RSS::Rss.new("0.91")
feed.channel = RSS::Rss::Channel.new
current = feed.channel
x = RSS::Maker::RSS091::Channel::SkipHours.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS091.new
feed = RSS::Rss.new("0.91")
feed.channel = RSS::Rss::Channel.new
current = RSS::Rss::Channel::SkipHours.new
x = RSS::Maker::RSS091::Channel::SkipHours::Hour.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS091.new
feed = RSS::Rss.new("0.91")
feed.channel = RSS::Rss::Channel.new
current = feed.channel
x = RSS::Maker::RSS091::Channel::Title.new(maker)
x.content = "A & B"
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS091.new
feed = RSS::Rss.new("0.91")
feed.channel = RSS::Rss::Channel.new
current = feed
x = RSS::Maker::RSS091::Image.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS091.new
feed = RSS::Rss.new("0.91")
feed.channel = RSS::Rss::Channel.new
current = feed
x = RSS::Maker::RSS091::Items.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS091.new
feed = RSS::Rss.new("0.91")
feed.channel = RSS::Rss::Channel.new
current = feed
x = RSS::Maker::RSS091::Items::Item.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS091.new
feed = RSS::Rss.new("0.91")
feed.channel = RSS::Rss::Channel.new
current = RSS::Rss::Channel::Item.new
x = RSS::Maker::RSS091::Items::Item::Authors.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS091.new
feed = RSS::Rss.new("0.91")
feed.channel = RSS::Rss::Channel.new
current = RSS::Rss::Channel::Item.new
x = RSS::Maker::RSS091::Items::Item::Categories.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS091.new
feed = RSS::Rss.new("0.91")
feed.channel = RSS::Rss::Channel.new
current = RSS::Rss::Channel::Item.new
x = RSS::Maker::RSS091::Items::Item::Content.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS091.new
feed = RSS::Rss.new("0.91")
feed.channel = RSS::Rss::Channel.new
current = RSS::Rss::Channel::Item.new
x = RSS::Maker::RSS091::Items::Item::Contributors.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS091.new
feed = RSS::Rss.new("0.91")
feed.channel = RSS::Rss::Channel.new
current = RSS::Rss::Channel::Item.new
x = RSS::Maker::RSS091::Items::Item::Description.new(maker)
x.content = "A & B"
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS091.new
feed = RSS::Rss.new("0.91")
feed.channel = RSS::Rss::Channel.new
current = RSS::Rss::Channel::Item.new
x = RSS::Maker::RSS091::Items::Item::Enclosure.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS091.new
feed = RSS::Rss.new("0.91")
feed.channel = RSS::Rss::Channel.new
current = RSS::Rss::Channel::Item.new
x = RSS::Maker::RSS091::Items::Item::Guid.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS091.new
feed = RSS::Rss.new("0.91")
feed.channel = RSS::Rss::Channel.new
current = RSS::Rss::Channel::Item.new
x = RSS::Maker::RSS091::Items::Item::Links.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end
