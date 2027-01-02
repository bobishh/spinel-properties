# targets: RSS::Maker::AtomCategory#to_feed RSS::Maker::AtomGenerator#to_feed RSS::Maker::AtomLink#to_feed RSS::Maker::AtomLogo#to_feed RSS::Maker::ITunesChannelModel::ITunesImageBase#to_feed RSS::Maker::ITunesChannelModel::ITunesOwnerBase#to_feed RSS::Maker::ITunesItemModel::ITunesDurationBase#to_feed RSS::Maker::ITunesItemModel::ITunesImageBase#to_feed RSS::Maker::ImageFaviconModel::ImageFaviconBase#to_feed RSS::Maker::ImageFaviconModel::ImageFaviconBase#have_required_values? RSS::Maker::ImageItemModel::ImageItemBase#to_feed RSS::Maker::ImageItemModel::ImageItemBase#have_required_values? RSS::Maker::RSS091::Channel::TaxonomyTopics#to_feed RSS::Maker::RSS091::Items::Item::TaxonomyTopics#to_feed RSS::Maker::RSS091::TaxonomyTopics::TaxonomyTopic#to_feed RSS::Maker::RSS091::TaxonomyTopics::TaxonomyTopic::TaxonomyTopics#to_feed RSS::Maker::RSS092::Channel::TaxonomyTopics#to_feed
require "rss"
maker = RSS::Maker::Atom::Feed.new
feed = RSS::Atom::Feed.new
current = feed
x = RSS::Maker::Atom::Feed::Channel::Categories::Category.new(maker)
x.term = "A & B"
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
x = RSS::Maker::Atom::Feed::Channel::Generator.new(maker)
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
x = RSS::Maker::Atom::Feed::Channel::Links::Link.new(maker)
x.href = "A & B"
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
x = RSS::Maker::Atom::Feed::Items::Item::Source::Logo.new(maker)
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
x = RSS::Maker::ChannelBase::ITunesImage.new(maker)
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
current = feed.channel
x = RSS::Maker::ChannelBase::ITunesOwner.new(maker)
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
x = RSS::Maker::ItemsBase::ItemBase::ITunesDuration.new(maker)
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
x = RSS::Maker::ItemsBase::ItemBase::ITunesImage.new(maker)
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
x = RSS::Maker::RSS20::Channel::ImageFavicon.new(maker)
p [:required, !!x.have_required_values?]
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
x = RSS::Maker::RSS20::Items::Item::ImageItem.new(maker)
p [:required, !!x.have_required_values?]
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
x = RSS::Maker::RSS091::Channel::TaxonomyTopics.new(maker)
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
x = RSS::Maker::RSS091::Items::Item::TaxonomyTopics.new(maker)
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
x = RSS::Maker::RSS091::TaxonomyTopics::TaxonomyTopic.new(maker)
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
x = RSS::Maker::RSS091::TaxonomyTopics::TaxonomyTopic::TaxonomyTopics.new(maker)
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
x = RSS::Maker::RSS092::Channel::TaxonomyTopics.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed, current)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end
