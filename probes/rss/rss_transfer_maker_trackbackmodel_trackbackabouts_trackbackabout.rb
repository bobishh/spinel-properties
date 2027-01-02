# targets: RSS::Maker::TrackBackModel::TrackBackAboutsBase::TrackBackAboutBase#to_feed RSS::Maker::TrackBackModel::TrackBackAboutsBase::TrackBackAboutBase#have_required_values? RSS::Maker::XMLStyleSheets::XMLStyleSheet#to_feed
require "rss"
maker = RSS::Maker::RSS20.new
feed = RSS::Rss.new("2.0")
feed.channel = RSS::Rss::Channel.new
current = RSS::Rss::Channel::Item.new
x = RSS::Maker::RSS20::Items::Item::TrackBackAbouts::TrackBackAbout.new(maker)
p [:required, !!x.have_required_values?]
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
x = RSS::Maker::XMLStyleSheets::XMLStyleSheet.new(maker)
begin
  before = current.to_s
  result = x.to_feed(feed)
  p [x.class, result.class, current.to_s != before, current.to_s.include?("&amp;")]
rescue RSS::Error => e
  p [x.class, e.class]
end
