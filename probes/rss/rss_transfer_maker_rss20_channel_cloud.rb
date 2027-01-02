# targets: RSS::Maker::RSS20::Channel::Cloud#to_feed RSS::Maker::RSS20::Channel::Generator#to_feed RSS::Maker::RSS20::Channel::TaxonomyTopics#to_feed RSS::Maker::RSS20::Items::Item::Authors#to_feed RSS::Maker::RSS20::Items::Item::Authors::Author#to_feed RSS::Maker::RSS20::Items::Item::Categories#to_feed RSS::Maker::RSS20::Items::Item::Categories::Category#to_feed RSS::Maker::RSS20::Items::Item::Enclosure#to_feed RSS::Maker::RSS20::Items::Item::Guid#to_feed RSS::Maker::RSS20::Items::Item::Source#to_feed RSS::Maker::RSS20::Items::Item::Source::Links#to_feed RSS::Maker::RSS20::Items::Item::Source::Links::Link#to_feed RSS::Maker::RSS20::Items::Item::TaxonomyTopics#to_feed RSS::Maker::RSS20::TaxonomyTopics::TaxonomyTopic#to_feed RSS::Maker::RSS20::TaxonomyTopics::TaxonomyTopic::TaxonomyTopics#to_feed
require "rss"
maker = RSS::Maker::RSS20.new
feed = RSS::Rss.new("2.0")
feed.channel = RSS::Rss::Channel.new
current = feed.channel
x = RSS::Maker::RSS20::Channel::Cloud.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS20.new
feed = RSS::Rss.new("2.0")
feed.channel = RSS::Rss::Channel.new
current = feed.channel
x = RSS::Maker::RSS20::Channel::Generator.new(maker)
x.content = "A & B"
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS20.new
feed = RSS::Rss.new("2.0")
feed.channel = RSS::Rss::Channel.new
current = feed.channel
x = RSS::Maker::RSS20::Channel::TaxonomyTopics.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS20.new
feed = RSS::Rss.new("2.0")
feed.channel = RSS::Rss::Channel.new
current = RSS::Rss::Channel::Item.new
x = RSS::Maker::RSS20::Items::Item::Authors.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS20.new
feed = RSS::Rss.new("2.0")
feed.channel = RSS::Rss::Channel.new
current = RSS::Rss::Channel::Item.new
x = RSS::Maker::RSS20::Items::Item::Authors::Author.new(maker)
x.name = "A & B"
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS20.new
feed = RSS::Rss.new("2.0")
feed.channel = RSS::Rss::Channel.new
current = RSS::Rss::Channel::Item.new
x = RSS::Maker::RSS20::Items::Item::Categories.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS20.new
feed = RSS::Rss.new("2.0")
feed.channel = RSS::Rss::Channel.new
current = RSS::Rss::Channel::Item.new
x = RSS::Maker::RSS20::Items::Item::Categories::Category.new(maker)
x.term = "A & B"
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS20.new
feed = RSS::Rss.new("2.0")
feed.channel = RSS::Rss::Channel.new
current = RSS::Rss::Channel::Item.new
x = RSS::Maker::RSS20::Items::Item::Enclosure.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS20.new
feed = RSS::Rss.new("2.0")
feed.channel = RSS::Rss::Channel.new
current = RSS::Rss::Channel::Item.new
x = RSS::Maker::RSS20::Items::Item::Guid.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS20.new
feed = RSS::Rss.new("2.0")
feed.channel = RSS::Rss::Channel.new
current = RSS::Rss::Channel::Item.new
x = RSS::Maker::RSS20::Items::Item::Source.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS20.new
feed = RSS::Rss.new("2.0")
feed.channel = RSS::Rss::Channel.new
current = RSS::Rss::Channel::Item::Source.new
x = RSS::Maker::RSS20::Items::Item::Source::Links.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS20.new
feed = RSS::Rss.new("2.0")
feed.channel = RSS::Rss::Channel.new
current = RSS::Rss::Channel::Item::Source.new
x = RSS::Maker::RSS20::Items::Item::Source::Links::Link.new(maker)
x.href = "A & B"
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS20.new
feed = RSS::Rss.new("2.0")
feed.channel = RSS::Rss::Channel.new
current = RSS::Rss::Channel::Item.new
x = RSS::Maker::RSS20::Items::Item::TaxonomyTopics.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS20.new
feed = RSS::Rss.new("2.0")
feed.channel = RSS::Rss::Channel.new
current = feed
x = RSS::Maker::RSS20::TaxonomyTopics::TaxonomyTopic.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS20.new
feed = RSS::Rss.new("2.0")
feed.channel = RSS::Rss::Channel.new
current = RSS::TaxonomyTopicModel::TaxonomyTopic.new
x = RSS::Maker::RSS20::TaxonomyTopics::TaxonomyTopic::TaxonomyTopics.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end
