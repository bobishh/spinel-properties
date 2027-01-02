# targets: RSS::Maker::Atom::Feed::Channel::SkipHours#to_feed RSS::Maker::Atom::Feed::Channel::TaxonomyTopics#to_feed RSS::Maker::Atom::Feed::Channel::Title#to_feed RSS::Maker::Atom::Feed::Image#to_feed RSS::Maker::Atom::Feed::Items#to_feed RSS::Maker::Atom::Feed::Items::Item#to_feed RSS::Maker::Atom::Feed::Items::Item#have_required_values? RSS::Maker::Atom::Feed::Items::Item::Authors::Author#to_feed RSS::Maker::Atom::Feed::Items::Item::Categories::Category.not_set_name RSS::Maker::Atom::Feed::Items::Item::Content#to_feed RSS::Maker::Atom::Feed::Items::Item::Content#xml RSS::Maker::Atom::Feed::Items::Item::Contributors::Contributor#to_feed RSS::Maker::Atom::Feed::Items::Item::Description#to_feed RSS::Maker::Atom::Feed::Items::Item::Enclosure#to_feed RSS::Maker::Atom::Feed::Items::Item::Guid#to_feed RSS::Maker::Atom::Feed::Items::Item::Links::Link.not_set_name RSS::Maker::Atom::Feed::Items::Item::Rights#to_feed
require "rss"
maker = RSS::Maker::Atom::Feed.new
feed = RSS::Atom::Feed.new
current = feed
x = RSS::Maker::Atom::Feed::Channel::SkipHours.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::Atom::Feed.new
feed = RSS::Atom::Feed.new
current = feed
x = RSS::Maker::Atom::Feed::Channel::TaxonomyTopics.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::Atom::Feed.new
feed = RSS::Atom::Feed.new
current = feed
x = RSS::Maker::Atom::Feed::Channel::Title.new(maker)
x.content = "A & B"
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::Atom::Feed.new
feed = RSS::Atom::Feed.new
current = feed
x = RSS::Maker::Atom::Feed::Image.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::Atom::Feed.new
feed = RSS::Atom::Feed.new
current = feed
x = RSS::Maker::Atom::Feed::Items.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::Atom::Feed.new
feed = RSS::Atom::Feed.new
current = feed
x = RSS::Maker::Atom::Feed::Items::Item.new(maker)
p [:required, !!x.have_required_values?]
begin
  before = current.to_s
  result = x.to_feed(feed)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::Atom::Feed.new
feed = RSS::Atom::Feed.new
current = RSS::Atom::Feed::Entry.new
x = RSS::Maker::Atom::Feed::Items::Item::Authors::Author.new(maker)
x.name = "A & B"
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

p [:required, RSS::Maker::Atom::Feed::Items::Item::Categories::Category.not_set_name]
maker = RSS::Maker::Atom::Feed.new
feed = RSS::Atom::Feed.new
current = RSS::Atom::Feed::Entry.new
x = RSS::Maker::Atom::Feed::Items::Item::Content.new(maker)
p [:empty, x.xml]
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::Atom::Feed.new
feed = RSS::Atom::Feed.new
current = RSS::Atom::Feed::Entry.new
x = RSS::Maker::Atom::Feed::Items::Item::Contributors::Contributor.new(maker)
x.name = "A & B"
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::Atom::Feed.new
feed = RSS::Atom::Feed.new
current = RSS::Atom::Feed::Entry.new
x = RSS::Maker::Atom::Feed::Items::Item::Description.new(maker)
x.content = "A & B"
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::Atom::Feed.new
feed = RSS::Atom::Feed.new
current = RSS::Atom::Feed::Entry.new
x = RSS::Maker::Atom::Feed::Items::Item::Enclosure.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::Atom::Feed.new
feed = RSS::Atom::Feed.new
current = RSS::Atom::Feed::Entry.new
x = RSS::Maker::Atom::Feed::Items::Item::Guid.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

p [:required, RSS::Maker::Atom::Feed::Items::Item::Links::Link.not_set_name]
maker = RSS::Maker::Atom::Feed.new
feed = RSS::Atom::Feed.new
current = RSS::Atom::Feed::Entry.new
x = RSS::Maker::Atom::Feed::Items::Item::Rights.new(maker)
x.content = "A & B"
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end
