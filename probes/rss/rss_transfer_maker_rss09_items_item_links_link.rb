# targets: RSS::Maker::RSS09::Items::Item::Links::Link#to_feed RSS::Maker::RSS09::Items::Item::Rights#to_feed RSS::Maker::RSS09::Items::Item::Source#to_feed RSS::Maker::RSS09::Items::Item::Source::Authors#to_feed RSS::Maker::RSS09::Items::Item::Source::Categories#to_feed RSS::Maker::RSS09::Items::Item::Source::Contributors#to_feed RSS::Maker::RSS09::Items::Item::Source::Generator#to_feed RSS::Maker::RSS09::Items::Item::Source::Icon#to_feed RSS::Maker::RSS09::Items::Item::Source::Links#to_feed RSS::Maker::RSS09::Items::Item::Source::Logo#to_feed RSS::Maker::RSS09::Items::Item::Source::Rights#to_feed RSS::Maker::RSS09::Items::Item::Source::Subtitle#to_feed RSS::Maker::RSS09::Items::Item::Source::Title#to_feed RSS::Maker::RSS09::Items::Item::Title#to_feed RSS::Maker::RSS09::Textinput#to_feed
require "rss"
maker = RSS::Maker::RSS091.new
feed = RSS::Rss.new("0.91")
feed.channel = RSS::Rss::Channel.new
current = RSS::Rss::Channel::Item.new
x = RSS::Maker::RSS091::Items::Item::Links::Link.new(maker)
x.href = "A & B"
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
x = RSS::Maker::RSS091::Items::Item::Rights.new(maker)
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
x = RSS::Maker::RSS091::Items::Item::Source.new(maker)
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
x = RSS::Maker::RSS091::Items::Item::Source::Authors.new(maker)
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
x = RSS::Maker::RSS091::Items::Item::Source::Categories.new(maker)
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
x = RSS::Maker::RSS091::Items::Item::Source::Contributors.new(maker)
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
x = RSS::Maker::RSS091::Items::Item::Source::Generator.new(maker)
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
x = RSS::Maker::RSS091::Items::Item::Source::Icon.new(maker)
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
x = RSS::Maker::RSS091::Items::Item::Source::Links.new(maker)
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
x = RSS::Maker::RSS091::Items::Item::Source::Logo.new(maker)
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
x = RSS::Maker::RSS091::Items::Item::Source::Rights.new(maker)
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
x = RSS::Maker::RSS091::Items::Item::Source::Subtitle.new(maker)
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
x = RSS::Maker::RSS091::Items::Item::Source::Title.new(maker)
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
x = RSS::Maker::RSS091::Items::Item::Title.new(maker)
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
x = RSS::Maker::RSS091::Textinput.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end
