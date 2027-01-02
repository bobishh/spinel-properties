# targets: RSS::Maker::RSS092::Items::Item::TaxonomyTopics#to_feed RSS::Maker::RSS092::TaxonomyTopics::TaxonomyTopic#to_feed RSS::Maker::RSS092::TaxonomyTopics::TaxonomyTopic::TaxonomyTopics#to_feed RSS::Maker::RSS09::Channel#to_feed RSS::Maker::RSS09::Channel::Authors#to_feed RSS::Maker::RSS09::Channel::Authors::Author#to_feed RSS::Maker::RSS09::Channel::Categories#to_feed RSS::Maker::RSS09::Channel::Cloud#to_feed RSS::Maker::RSS09::Channel::Contributors#to_feed RSS::Maker::RSS09::Channel::Copyright#to_feed RSS::Maker::RSS09::Channel::Description#to_feed RSS::Maker::RSS09::Channel::Generator#to_feed RSS::Maker::RSS09::Channel::Links#to_feed RSS::Maker::RSS09::Channel::Links::Link#to_feed RSS::Maker::RSS09::Channel::SkipDays#to_feed
require "rss"
maker = RSS::Maker::RSS091.new
feed = RSS::Rss.new("0.91")
feed.channel = RSS::Rss::Channel.new
current = RSS::Rss::Channel::Item.new
x = RSS::Maker::RSS092::Items::Item::TaxonomyTopics.new(maker)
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
x = RSS::Maker::RSS092::TaxonomyTopics::TaxonomyTopic.new(maker)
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
current = RSS::TaxonomyTopicModel::TaxonomyTopic.new
x = RSS::Maker::RSS092::TaxonomyTopics::TaxonomyTopic::TaxonomyTopics.new(maker)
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
x = RSS::Maker::RSS091::Channel.new(maker)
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
current = feed.channel
x = RSS::Maker::RSS091::Channel::Authors.new(maker)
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
x = RSS::Maker::RSS091::Channel::Authors::Author.new(maker)
x.name = "A & B"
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
x = RSS::Maker::RSS091::Channel::Categories.new(maker)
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
x = RSS::Maker::RSS091::Channel::Cloud.new(maker)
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
x = RSS::Maker::RSS091::Channel::Contributors.new(maker)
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
x = RSS::Maker::RSS091::Channel::Copyright.new(maker)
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
current = feed.channel
x = RSS::Maker::RSS091::Channel::Description.new(maker)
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
current = feed.channel
x = RSS::Maker::RSS091::Channel::Generator.new(maker)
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
current = feed.channel
x = RSS::Maker::RSS091::Channel::Links.new(maker)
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
x = RSS::Maker::RSS091::Channel::Links::Link.new(maker)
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
current = feed.channel
x = RSS::Maker::RSS091::Channel::SkipDays.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end
