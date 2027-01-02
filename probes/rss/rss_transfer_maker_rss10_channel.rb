# targets: RSS::Maker::RSS10::Channel#to_feed RSS::Maker::RSS10::Channel::Authors#to_feed RSS::Maker::RSS10::Channel::Authors::Author#to_feed RSS::Maker::RSS10::Channel::Categories#to_feed RSS::Maker::RSS10::Channel::Cloud#to_feed RSS::Maker::RSS10::Channel::Contributors#to_feed RSS::Maker::RSS10::Channel::Copyright#to_feed RSS::Maker::RSS10::Channel::Description#to_feed RSS::Maker::RSS10::Channel::Generator#to_feed RSS::Maker::RSS10::Channel::Links#to_feed RSS::Maker::RSS10::Channel::Links::Link#to_feed RSS::Maker::RSS10::Channel::SkipDays#to_feed RSS::Maker::RSS10::Channel::SkipHours#to_feed RSS::Maker::RSS10::Channel::TaxonomyTopics#to_feed RSS::Maker::RSS10::Channel::Title#to_feed
require "rss"
maker = RSS::Maker::RSS10.new
feed = RSS::RDF.new
feed.channel = RSS::RDF::Channel.new
current = feed
x = RSS::Maker::RSS10::Channel.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS10.new
feed = RSS::RDF.new
feed.channel = RSS::RDF::Channel.new
current = feed.channel
x = RSS::Maker::RSS10::Channel::Authors.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS10.new
feed = RSS::RDF.new
feed.channel = RSS::RDF::Channel.new
current = feed.channel
x = RSS::Maker::RSS10::Channel::Authors::Author.new(maker)
x.name = "A & B"
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS10.new
feed = RSS::RDF.new
feed.channel = RSS::RDF::Channel.new
current = feed.channel
x = RSS::Maker::RSS10::Channel::Categories.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS10.new
feed = RSS::RDF.new
feed.channel = RSS::RDF::Channel.new
current = feed.channel
x = RSS::Maker::RSS10::Channel::Cloud.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS10.new
feed = RSS::RDF.new
feed.channel = RSS::RDF::Channel.new
current = feed.channel
x = RSS::Maker::RSS10::Channel::Contributors.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS10.new
feed = RSS::RDF.new
feed.channel = RSS::RDF::Channel.new
current = feed.channel
x = RSS::Maker::RSS10::Channel::Copyright.new(maker)
x.content = "A & B"
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS10.new
feed = RSS::RDF.new
feed.channel = RSS::RDF::Channel.new
current = feed.channel
x = RSS::Maker::RSS10::Channel::Description.new(maker)
x.content = "A & B"
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS10.new
feed = RSS::RDF.new
feed.channel = RSS::RDF::Channel.new
current = feed.channel
x = RSS::Maker::RSS10::Channel::Generator.new(maker)
x.content = "A & B"
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS10.new
feed = RSS::RDF.new
feed.channel = RSS::RDF::Channel.new
current = feed.channel
x = RSS::Maker::RSS10::Channel::Links.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS10.new
feed = RSS::RDF.new
feed.channel = RSS::RDF::Channel.new
current = feed.channel
x = RSS::Maker::RSS10::Channel::Links::Link.new(maker)
x.href = "A & B"
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS10.new
feed = RSS::RDF.new
feed.channel = RSS::RDF::Channel.new
current = feed.channel
x = RSS::Maker::RSS10::Channel::SkipDays.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS10.new
feed = RSS::RDF.new
feed.channel = RSS::RDF::Channel.new
current = feed.channel
x = RSS::Maker::RSS10::Channel::SkipHours.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS10.new
feed = RSS::RDF.new
feed.channel = RSS::RDF::Channel.new
current = feed.channel
x = RSS::Maker::RSS10::Channel::TaxonomyTopics.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS10.new
feed = RSS::RDF.new
feed.channel = RSS::RDF::Channel.new
current = feed.channel
x = RSS::Maker::RSS10::Channel::Title.new(maker)
x.content = "A & B"
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end
