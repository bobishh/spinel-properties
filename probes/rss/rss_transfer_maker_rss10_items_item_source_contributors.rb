# targets: RSS::Maker::RSS10::Items::Item::Source::Contributors#to_feed RSS::Maker::RSS10::Items::Item::Source::Generator#to_feed RSS::Maker::RSS10::Items::Item::Source::Icon#to_feed RSS::Maker::RSS10::Items::Item::Source::Links#to_feed RSS::Maker::RSS10::Items::Item::Source::Logo#to_feed RSS::Maker::RSS10::Items::Item::Source::Rights#to_feed RSS::Maker::RSS10::Items::Item::Source::Subtitle#to_feed RSS::Maker::RSS10::Items::Item::Source::Title#to_feed RSS::Maker::RSS10::Items::Item::TaxonomyTopics#to_feed RSS::Maker::RSS10::Items::Item::Title#to_feed RSS::Maker::RSS10::TaxonomyTopics::TaxonomyTopic#to_feed RSS::Maker::RSS10::TaxonomyTopics::TaxonomyTopic::TaxonomyTopics#to_feed RSS::Maker::RSS10::Textinput#to_feed RSS::Maker::RSS10::Textinput#have_required_values? RSS::Maker::RSS20::Channel::Categories#to_feed RSS::Maker::RSS20::Channel::Categories::Category#to_feed
require "rss"
maker = RSS::Maker::RSS10.new
feed = RSS::RDF.new
feed.channel = RSS::RDF::Channel.new
current = RSS::RDF::Item.new
x = RSS::Maker::RSS10::Items::Item::Source::Contributors.new(maker)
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
x = RSS::Maker::RSS10::Items::Item::Source::Generator.new(maker)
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
x = RSS::Maker::RSS10::Items::Item::Source::Icon.new(maker)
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
x = RSS::Maker::RSS10::Items::Item::Source::Links.new(maker)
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
x = RSS::Maker::RSS10::Items::Item::Source::Logo.new(maker)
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
x = RSS::Maker::RSS10::Items::Item::Source::Rights.new(maker)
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
x = RSS::Maker::RSS10::Items::Item::Source::Subtitle.new(maker)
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
x = RSS::Maker::RSS10::Items::Item::Source::Title.new(maker)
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
x = RSS::Maker::RSS10::Items::Item::TaxonomyTopics.new(maker)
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
x = RSS::Maker::RSS10::Items::Item::Title.new(maker)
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
current = feed
x = RSS::Maker::RSS10::TaxonomyTopics::TaxonomyTopic.new(maker)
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
current = RSS::TaxonomyTopicModel::TaxonomyTopic.new
x = RSS::Maker::RSS10::TaxonomyTopics::TaxonomyTopic::TaxonomyTopics.new(maker)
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
current = feed
x = RSS::Maker::RSS10::Textinput.new(maker)
p [:required, !!x.have_required_values?]
begin
  before = current.to_s
  result = x.to_feed(feed)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::RSS20.new
feed = RSS::Rss.new("2.0")
feed.channel = RSS::Rss::Channel.new
current = feed.channel
x = RSS::Maker::RSS20::Channel::Categories.new(maker)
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
x = RSS::Maker::RSS20::Channel::Categories::Category.new(maker)
x.term = "A & B"
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end
