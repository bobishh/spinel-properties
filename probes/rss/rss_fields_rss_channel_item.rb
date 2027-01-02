# targets: RSS::Rss::Channel::Item#author= RSS::Rss::Channel::Item#author RSS::Rss::Channel::Item#category= RSS::Rss::Channel::Item#category RSS::Rss::Channel::Item#set_category RSS::Rss::Channel::Item#comments= RSS::Rss::Channel::Item#comments RSS::Rss::Channel::Item#content_encoded= RSS::Rss::Channel::Item#content_encoded RSS::Rss::Channel::Item#date= RSS::Rss::Channel::Item#date RSS::Rss::Channel::Item#date_without_dc_date= RSS::Rss::Channel::Item#description= RSS::Rss::Channel::Item#description RSS::Rss::Channel::Item#enclosure= RSS::Rss::Channel::Item#enclosure RSS::Rss::Channel::Item#guid= RSS::Rss::Channel::Item#guid RSS::Rss::Channel::Item#itunes_author= RSS::Rss::Channel::Item#itunes_author RSS::Rss::Channel::Item#itunes_block= RSS::Rss::Channel::Item#itunes_block RSS::Rss::Channel::Item#itunes_duration= RSS::Rss::Channel::Item#itunes_duration RSS::Rss::Channel::Item#itunes_email= RSS::Rss::Channel::Item#itunes_email RSS::Rss::Channel::Item#itunes_episode= RSS::Rss::Channel::Item#itunes_episode RSS::Rss::Channel::Item#itunes_episodeType= RSS::Rss::Channel::Item#itunes_episodeType RSS::Rss::Channel::Item#itunes_explicit= RSS::Rss::Channel::Item#itunes_explicit RSS::Rss::Channel::Item#itunes_image= RSS::Rss::Channel::Item#itunes_image RSS::Rss::Channel::Item#itunes_keywords= RSS::Rss::Channel::Item#itunes_keywords RSS::Rss::Channel::Item#itunes_name= RSS::Rss::Channel::Item#itunes_name RSS::Rss::Channel::Item#itunes_season= RSS::Rss::Channel::Item#itunes_season RSS::Rss::Channel::Item#itunes_subtitle= RSS::Rss::Channel::Item#itunes_subtitle RSS::Rss::Channel::Item#itunes_summary= RSS::Rss::Channel::Item#itunes_summary RSS::Rss::Channel::Item#itunes_title= RSS::Rss::Channel::Item#itunes_title RSS::Rss::Channel::Item#link= RSS::Rss::Channel::Item#link RSS::Rss::Channel::Item#pubDate= RSS::Rss::Channel::Item#pubDate RSS::Rss::Channel::Item#source= RSS::Rss::Channel::Item#source RSS::Rss::Channel::Item#title= RSS::Rss::Channel::Item#title RSS::Rss::Channel::Item#trackback_about= RSS::Rss::Channel::Item#trackback_about RSS::Rss::Channel::Item#set_trackback_about RSS::Rss::Channel::Item#trackback_ping= RSS::Rss::Channel::Item#trackback_ping RSS::Rss::Channel::Item#categories RSS::Rss::Channel::Item#itunes_block? RSS::Rss::Channel::Item#itunes_explicit? RSS::Rss::Channel::Item#itunes_keywords_content RSS::Rss::Channel::Item#trackback_abouts
require "rss"
def field_value(v)
  case v
  when String, Integer, TrueClass, FalseClass, NilClass, Symbol then v
  when Time then v.to_i
  when Array then [v.size, v.first.class]
  when RSS::Element then [v.class, v.parent.nil?]
  else v.class
  end
end
x = RSS::Rss::Channel::Item.new
p [:receiver, x.class]
p [:before, :author, field_value(x.author)]
v = "A & <B>"
x.author = v
p [:after, :author, field_value(x.author), x.author.equal?(v)]
p [:before, :category, field_value(x.category)]
v = RSS::Rss::Channel::Item::Category.new
x.category = v
p [:after, :category, field_value(x.category), x.category.equal?(v)]
x.set_category(RSS::Rss::Channel::Item::Category.new)
p [:again, :category, field_value(x.category)]
p [:before, :comments, field_value(x.comments)]
v = "A & <B>"
x.comments = v
p [:after, :comments, field_value(x.comments), x.comments.equal?(v)]
p [:before, :content_encoded, field_value(x.content_encoded)]
v = "A & <B>"
x.content_encoded = v
p [:after, :content_encoded, field_value(x.content_encoded), x.content_encoded.equal?(v)]
p [:before, :date, field_value(x.date)]
v = Time.utc(2024,2,29)
x.date = v
p [:after, :date, field_value(x.date), x.date.equal?(v)]
p [:before, :date_without_dc_date, field_value(x.date)]
v = Time.utc(2024,2,29)
x.date_without_dc_date = v
p [:after, :date_without_dc_date, field_value(x.date), x.date.equal?(v)]
p [:before, :description, field_value(x.description)]
v = "A & <B>"
x.description = v
p [:after, :description, field_value(x.description), x.description.equal?(v)]
p [:before, :enclosure, field_value(x.enclosure)]
v = RSS::Rss::Channel::Item::Enclosure.new
x.enclosure = v
p [:after, :enclosure, field_value(x.enclosure), x.enclosure.equal?(v)]
p [:before, :guid, field_value(x.guid)]
v = RSS::Rss::Channel::Item::Guid.new
x.guid = v
p [:after, :guid, field_value(x.guid), x.guid.equal?(v)]
p [:before, :itunes_author, field_value(x.itunes_author)]
v = "A & <B>"
x.itunes_author = v
p [:after, :itunes_author, field_value(x.itunes_author), x.itunes_author.equal?(v)]
p [:before, :itunes_block, field_value(x.itunes_block)]
v = "yes"
x.itunes_block = v
p [:after, :itunes_block, field_value(x.itunes_block), x.itunes_block.equal?(v)]
p [:before, :itunes_duration, field_value(x.itunes_duration)]
v = RSS::ITunesItemModel::ITunesDuration.new
x.itunes_duration = v
p [:after, :itunes_duration, field_value(x.itunes_duration), x.itunes_duration.equal?(v)]
p [:before, :itunes_email, field_value(x.itunes_email)]
v = "A & <B>"
x.itunes_email = v
p [:after, :itunes_email, field_value(x.itunes_email), x.itunes_email.equal?(v)]
p [:before, :itunes_episode, field_value(x.itunes_episode)]
v = 3
x.itunes_episode = v
p [:after, :itunes_episode, field_value(x.itunes_episode), x.itunes_episode.equal?(v)]
p [:before, :itunes_episodeType, field_value(x.itunes_episodeType)]
v = "full"
x.itunes_episodeType = v
p [:after, :itunes_episodeType, field_value(x.itunes_episodeType), x.itunes_episodeType.equal?(v)]
p [:before, :itunes_explicit, field_value(x.itunes_explicit)]
v = "yes"
x.itunes_explicit = v
p [:after, :itunes_explicit, field_value(x.itunes_explicit), x.itunes_explicit.equal?(v)]
p [:before, :itunes_image, field_value(x.itunes_image)]
v = RSS::ITunesItemModel::ITunesImage.new
x.itunes_image = v
p [:after, :itunes_image, field_value(x.itunes_image), x.itunes_image.equal?(v)]
p [:before, :itunes_keywords, field_value(x.itunes_keywords)]
v = "one, two, one"
x.itunes_keywords = v
p [:after, :itunes_keywords, field_value(x.itunes_keywords), x.itunes_keywords.equal?(v)]
p [:before, :itunes_name, field_value(x.itunes_name)]
v = "A & <B>"
x.itunes_name = v
p [:after, :itunes_name, field_value(x.itunes_name), x.itunes_name.equal?(v)]
p [:before, :itunes_season, field_value(x.itunes_season)]
v = 3
x.itunes_season = v
p [:after, :itunes_season, field_value(x.itunes_season), x.itunes_season.equal?(v)]
p [:before, :itunes_subtitle, field_value(x.itunes_subtitle)]
v = "A & <B>"
x.itunes_subtitle = v
p [:after, :itunes_subtitle, field_value(x.itunes_subtitle), x.itunes_subtitle.equal?(v)]
p [:before, :itunes_summary, field_value(x.itunes_summary)]
v = "A & <B>"
x.itunes_summary = v
p [:after, :itunes_summary, field_value(x.itunes_summary), x.itunes_summary.equal?(v)]
p [:before, :itunes_title, field_value(x.itunes_title)]
v = "A & <B>"
x.itunes_title = v
p [:after, :itunes_title, field_value(x.itunes_title), x.itunes_title.equal?(v)]
p [:before, :link, field_value(x.link)]
v = "https://example.invalid/x?a=1&b=2"
x.link = v
p [:after, :link, field_value(x.link), x.link.equal?(v)]
p [:before, :pubDate, field_value(x.pubDate)]
v = Time.utc(2024,2,29)
x.pubDate = v
p [:after, :pubDate, field_value(x.pubDate), x.pubDate.equal?(v)]
p [:before, :source, field_value(x.source)]
v = RSS::Rss::Channel::Item::Source.new
x.source = v
p [:after, :source, field_value(x.source), x.source.equal?(v)]
p [:before, :title, field_value(x.title)]
v = "A & <B>"
x.title = v
p [:after, :title, field_value(x.title), x.title.equal?(v)]
p [:before, :trackback_about, field_value(x.trackback_about)]
v = RSS::TrackBackModel20::TrackBackAbout.new
x.trackback_about = v
p [:after, :trackback_about, field_value(x.trackback_about), x.trackback_about.equal?(v)]
x.set_trackback_about(RSS::TrackBackModel20::TrackBackAbout.new)
p [:again, :trackback_about, field_value(x.trackback_about)]
p [:before, :trackback_ping, field_value(x.trackback_ping)]
v = RSS::TrackBackModel20::TrackBackPing.new
x.trackback_ping = v
p [:after, :trackback_ping, field_value(x.trackback_ping), x.trackback_ping.equal?(v)]
p [:categories, field_value(x.categories)]
p [:itunes_block?, field_value(x.itunes_block?)]
p [:itunes_explicit?, field_value(x.itunes_explicit?)]
p [:itunes_keywords_content, field_value(x.itunes_keywords_content)]
p [:trackback_abouts, field_value(x.trackback_abouts)]
