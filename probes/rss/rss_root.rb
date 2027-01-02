# targets: RSS::RootElementMixin#encoding RSS::RootElementMixin#feed_info RSS::RootElementMixin#feed_subtype RSS::RootElementMixin#feed_type RSS::RootElementMixin#feed_version RSS::RootElementMixin#output_encoding RSS::RootElementMixin#setup_maker RSS::RootElementMixin#standalone RSS::RootElementMixin#standalone= RSS::RootElementMixin#to_atom RSS::RootElementMixin#to_feed RSS::RootElementMixin#to_rss RSS::RootElementMixin#to_xml RSS::RootElementMixin#version RSS::RootElementMixin#version= RSS::XMLStyleSheetMixin#xml_stylesheets RSS::XMLStyleSheetMixin#xml_stylesheets= RSS::XMLStyleSheet#setup_maker RSS::Rss#setup_maker_elements RSS::RootElementMixin#encoding=
require "rss"
f = RSS::Rss.new("2.0")
f.channel = RSS::Rss::Channel.new
f.channel.title = "Title"
f.channel.link = "https://example.invalid/"
f.channel.description = "text"
f.version = "1.0"
f.encoding = "UTF-8"
f.standalone = true
p [:settings, f.version, f.encoding, f.standalone, f.output_encoding]
p [:feed, f.feed_type, f.feed_subtype, f.feed_version, f.feed_info]
style = RSS::XMLStyleSheet.new("href"=>"a.css")
f.xml_stylesheets = [style]
p [:stylesheet, f.xml_stylesheets.first.href, f.to_xml.include?("a.css")]
m = RSS::Maker::RSS20.new
style.setup_maker(m)
f.setup_maker(m)
f.setup_maker_elements(m)
p [:copy, m.channel.title, m.xml_stylesheets.size]
p [:convert, f.to_feed("2.0").channel.title, f.to_rss("2.0").channel.link]
begin
  f.to_atom("feed")
rescue RSS::Error => e
  p [:insufficient, e.class]
end
