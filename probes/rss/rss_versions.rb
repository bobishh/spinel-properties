# targets: RSS::Maker.[] RSS::Maker.add_maker RSS::Maker.make RSS::Maker.makers RSS::Maker.supported? RSS::Maker.versions RSS::Maker::RSSBase#make RSS::Maker::RSSBase#to_feed RSS::Maker::RSSBase.make
require "rss"
def fill(m)
  m.channel.title = "A & B"
  m.channel.description = "<text>"
  m.channel.link = "https://example.invalid/"
end
p [:catalog, RSS::Maker.versions.include?("2.0"), RSS::Maker.makers.include?(RSS::Maker::RSS20)]
p [:support, RSS::Maker.supported?("2.0"), RSS::Maker.supported?("missing"), RSS::Maker["2.0"]]
RSS::Maker.add_maker("fixture", "2.0", RSS::Maker::RSS20)
feed = RSS::Maker.make("fixture") { |m| fill(m) }
p [:xml, feed.items.size, feed.to_s.include?("A &amp; B"), feed.to_s.include?("&lt;text&gt;")]
p [:factory, RSS::Maker::RSS20.make { |m| fill(m) }.channel.title]
m = RSS::Maker::RSS20.new
begin
  m.to_feed
rescue RSS::Error => e
  p [:incomplete, e.class]
end
p [:direct, m.make { |item| fill(item) }.channel.description]
