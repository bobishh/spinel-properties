# targets: RSS::Maker::Atom::Feed::Items::Item::Source#to_feed RSS::Maker::Atom::Feed::Items::Item::Source::Authors::Author#to_feed RSS::Maker::Atom::Feed::Items::Item::Source::Categories::Category.not_set_name RSS::Maker::Atom::Feed::Items::Item::Source::Contributors::Contributor#to_feed RSS::Maker::Atom::Feed::Items::Item::Source::Generator.not_set_name RSS::Maker::Atom::Feed::Items::Item::Source::Icon#to_feed RSS::Maker::Atom::Feed::Items::Item::Source::Links::Link.not_set_name RSS::Maker::Atom::Feed::Items::Item::Source::Logo.not_set_name RSS::Maker::Atom::Feed::Items::Item::Source::Rights#to_feed RSS::Maker::Atom::Feed::Items::Item::Source::Subtitle#to_feed RSS::Maker::Atom::Feed::Items::Item::Source::Title#to_feed RSS::Maker::Atom::Feed::Items::Item::TaxonomyTopics#to_feed RSS::Maker::Atom::Feed::Items::Item::Title#to_feed RSS::Maker::Atom::Feed::TaxonomyTopics::TaxonomyTopic#to_feed RSS::Maker::Atom::Feed::TaxonomyTopics::TaxonomyTopic::TaxonomyTopics#to_feed
require "rss"
maker = RSS::Maker::Atom::Feed.new
feed = RSS::Atom::Feed.new
current = RSS::Atom::Feed::Entry.new
x = RSS::Maker::Atom::Feed::Items::Item::Source.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::Atom::Feed.new
feed = RSS::Atom::Feed.new
current = RSS::Atom::Feed::Entry::Source.new
x = RSS::Maker::Atom::Feed::Items::Item::Source::Authors::Author.new(maker)
x.name = "A & B"
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

p [:required, RSS::Maker::Atom::Feed::Items::Item::Source::Categories::Category.not_set_name]
maker = RSS::Maker::Atom::Feed.new
feed = RSS::Atom::Feed.new
current = RSS::Atom::Feed::Entry::Source.new
x = RSS::Maker::Atom::Feed::Items::Item::Source::Contributors::Contributor.new(maker)
x.name = "A & B"
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

p [:required, RSS::Maker::Atom::Feed::Items::Item::Source::Generator.not_set_name]
maker = RSS::Maker::Atom::Feed.new
feed = RSS::Atom::Feed.new
current = RSS::Atom::Feed::Entry::Source.new
x = RSS::Maker::Atom::Feed::Items::Item::Source::Icon.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

p [:required, RSS::Maker::Atom::Feed::Items::Item::Source::Links::Link.not_set_name]
p [:required, RSS::Maker::Atom::Feed::Items::Item::Source::Logo.not_set_name]
maker = RSS::Maker::Atom::Feed.new
feed = RSS::Atom::Feed.new
current = RSS::Atom::Feed::Entry::Source.new
x = RSS::Maker::Atom::Feed::Items::Item::Source::Rights.new(maker)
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
current = RSS::Atom::Feed::Entry::Source.new
x = RSS::Maker::Atom::Feed::Items::Item::Source::Subtitle.new(maker)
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
current = RSS::Atom::Feed::Entry::Source.new
x = RSS::Maker::Atom::Feed::Items::Item::Source::Title.new(maker)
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
x = RSS::Maker::Atom::Feed::Items::Item::TaxonomyTopics.new(maker)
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
x = RSS::Maker::Atom::Feed::Items::Item::Title.new(maker)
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
x = RSS::Maker::Atom::Feed::TaxonomyTopics::TaxonomyTopic.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end

maker = RSS::Maker::Atom::Feed.new
feed = RSS::Atom::Feed.new
current = RSS::TaxonomyTopicModel::TaxonomyTopic.new
x = RSS::Maker::Atom::Feed::TaxonomyTopics::TaxonomyTopic::TaxonomyTopics.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end
