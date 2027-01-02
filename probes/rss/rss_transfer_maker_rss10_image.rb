# targets: RSS::Maker::RSS10::Image#to_feed RSS::Maker::RSS10::Image#have_required_values? RSS::Maker::RSS10::Items#to_feed RSS::Maker::RSS10::Items::Item#to_feed RSS::Maker::RSS10::Items::Item::Authors#to_feed RSS::Maker::RSS10::Items::Item::Categories#to_feed RSS::Maker::RSS10::Items::Item::Content#to_feed RSS::Maker::RSS10::Items::Item::Contributors#to_feed RSS::Maker::RSS10::Items::Item::Description#to_feed RSS::Maker::RSS10::Items::Item::Enclosure#to_feed RSS::Maker::RSS10::Items::Item::Guid#to_feed RSS::Maker::RSS10::Items::Item::Links#to_feed RSS::Maker::RSS10::Items::Item::Rights#to_feed RSS::Maker::RSS10::Items::Item::Source#to_feed RSS::Maker::RSS10::Items::Item::Source::Authors#to_feed RSS::Maker::RSS10::Items::Item::Source::Categories#to_feed
require "rss"
maker = RSS::Maker::RSS10.new
feed = RSS::RDF.new
feed.channel = RSS::RDF::Channel.new
current = feed
x = RSS::Maker::RSS10::Image.new(maker)
p [:required, !!x.have_required_values?]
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
current = feed
x = RSS::Maker::RSS10::Items.new(maker)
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
current = feed
x = RSS::Maker::RSS10::Items::Item.new(maker)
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
current = RSS::RDF::Item.new
x = RSS::Maker::RSS10::Items::Item::Authors.new(maker)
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
current = RSS::RDF::Item.new
x = RSS::Maker::RSS10::Items::Item::Categories.new(maker)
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
current = RSS::RDF::Item.new
x = RSS::Maker::RSS10::Items::Item::Content.new(maker)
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
current = RSS::RDF::Item.new
x = RSS::Maker::RSS10::Items::Item::Contributors.new(maker)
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
current = RSS::RDF::Item.new
x = RSS::Maker::RSS10::Items::Item::Description.new(maker)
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
current = RSS::RDF::Item.new
x = RSS::Maker::RSS10::Items::Item::Enclosure.new(maker)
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
current = RSS::RDF::Item.new
x = RSS::Maker::RSS10::Items::Item::Guid.new(maker)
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
current = RSS::RDF::Item.new
x = RSS::Maker::RSS10::Items::Item::Links.new(maker)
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
current = RSS::RDF::Item.new
x = RSS::Maker::RSS10::Items::Item::Rights.new(maker)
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
current = RSS::RDF::Item.new
x = RSS::Maker::RSS10::Items::Item::Source.new(maker)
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
current = RSS::RDF::Item.new
x = RSS::Maker::RSS10::Items::Item::Source::Authors.new(maker)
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
current = RSS::RDF::Item.new
x = RSS::Maker::RSS10::Items::Item::Source::Categories.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end
