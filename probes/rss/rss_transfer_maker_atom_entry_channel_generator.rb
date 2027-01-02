# targets: RSS::Maker::Atom::Entry::Channel::Generator.not_set_name RSS::Maker::Atom::Entry::Channel::TaxonomyTopics#to_feed RSS::Maker::Atom::Entry::Items#to_feed RSS::Maker::Atom::Entry::Items::Item#to_feed RSS::Maker::Atom::Entry::Items::Item::TaxonomyTopics#to_feed RSS::Maker::Atom::Entry::TaxonomyTopics::TaxonomyTopic#to_feed RSS::Maker::Atom::Entry::TaxonomyTopics::TaxonomyTopic::TaxonomyTopics#to_feed RSS::Maker::Atom::Feed::Channel#to_feed RSS::Maker::Atom::Feed::Channel#have_required_values? RSS::Maker::Atom::Feed::Channel::Authors::Author#to_feed RSS::Maker::Atom::Feed::Channel::Categories::Category.not_set_name RSS::Maker::Atom::Feed::Channel::Cloud#to_feed RSS::Maker::Atom::Feed::Channel::Contributors::Contributor#to_feed RSS::Maker::Atom::Feed::Channel::Copyright#to_feed RSS::Maker::Atom::Feed::Channel::Description#to_feed RSS::Maker::Atom::Feed::Channel::Generator.not_set_name RSS::Maker::Atom::Feed::Channel::Links::Link.not_set_name RSS::Maker::Atom::Feed::Channel::SkipDays#to_feed
require "rss"
p [:required, RSS::Maker::Atom::Entry::Channel::Generator.not_set_name]
maker = RSS::Maker::Atom::Entry.new
feed = RSS::Atom::Entry.new
current = feed
x = RSS::Maker::Atom::Entry::Channel::TaxonomyTopics.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::Atom::Entry.new
feed = RSS::Atom::Entry.new
current = feed
x = RSS::Maker::Atom::Entry::Items.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::Atom::Entry.new
feed = RSS::Atom::Entry.new
current = feed
x = RSS::Maker::Atom::Entry::Items::Item.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::Atom::Entry.new
feed = RSS::Atom::Entry.new
current = RSS::Atom::Feed::Entry.new
x = RSS::Maker::Atom::Entry::Items::Item::TaxonomyTopics.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::Atom::Entry.new
feed = RSS::Atom::Entry.new
current = feed
x = RSS::Maker::Atom::Entry::TaxonomyTopics::TaxonomyTopic.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::Atom::Entry.new
feed = RSS::Atom::Entry.new
current = RSS::TaxonomyTopicModel::TaxonomyTopic.new
x = RSS::Maker::Atom::Entry::TaxonomyTopics::TaxonomyTopic::TaxonomyTopics.new(maker)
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
x = RSS::Maker::Atom::Feed::Channel.new(maker)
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
current = feed
x = RSS::Maker::Atom::Feed::Channel::Authors::Author.new(maker)
x.name = "A & B"
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

p [:required, RSS::Maker::Atom::Feed::Channel::Categories::Category.not_set_name]
maker = RSS::Maker::Atom::Feed.new
feed = RSS::Atom::Feed.new
current = feed
x = RSS::Maker::Atom::Feed::Channel::Cloud.new(maker)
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
x = RSS::Maker::Atom::Feed::Channel::Contributors::Contributor.new(maker)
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
current = feed
x = RSS::Maker::Atom::Feed::Channel::Copyright.new(maker)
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
x = RSS::Maker::Atom::Feed::Channel::Description.new(maker)
x.content = "A & B"
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

p [:required, RSS::Maker::Atom::Feed::Channel::Generator.not_set_name]
p [:required, RSS::Maker::Atom::Feed::Channel::Links::Link.not_set_name]
maker = RSS::Maker::Atom::Feed.new
feed = RSS::Atom::Feed.new
current = feed
x = RSS::Maker::Atom::Feed::Channel::SkipDays.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end
