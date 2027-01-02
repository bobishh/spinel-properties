# targets: RSS::Maker::ItemsBase::ItemBase#author= RSS::Maker::ItemsBase::ItemBase#author RSS::Maker::ItemsBase::ItemBase#comments= RSS::Maker::ItemsBase::ItemBase#comments RSS::Maker::ItemsBase::ItemBase#content_encoded= RSS::Maker::ItemsBase::ItemBase#content_encoded RSS::Maker::ItemsBase::ItemBase#contributor= RSS::Maker::ItemsBase::ItemBase#contributor RSS::Maker::ItemsBase::ItemBase#date= RSS::Maker::ItemsBase::ItemBase#date RSS::Maker::ItemsBase::ItemBase#description= RSS::Maker::ItemsBase::ItemBase#description RSS::Maker::ItemsBase::ItemBase#id= RSS::Maker::ItemsBase::ItemBase#id RSS::Maker::ItemsBase::ItemBase#itunes_author= RSS::Maker::ItemsBase::ItemBase#itunes_author RSS::Maker::ItemsBase::ItemBase#itunes_block= RSS::Maker::ItemsBase::ItemBase#itunes_block RSS::Maker::ItemsBase::ItemBase#itunes_duration= RSS::Maker::ItemsBase::ItemBase#itunes_duration RSS::Maker::ItemsBase::ItemBase#itunes_email= RSS::Maker::ItemsBase::ItemBase#itunes_email RSS::Maker::ItemsBase::ItemBase#itunes_episode= RSS::Maker::ItemsBase::ItemBase#itunes_episode RSS::Maker::ItemsBase::ItemBase#itunes_episodeType= RSS::Maker::ItemsBase::ItemBase#itunes_episodeType RSS::Maker::ItemsBase::ItemBase#itunes_explicit= RSS::Maker::ItemsBase::ItemBase#itunes_explicit RSS::Maker::ItemsBase::ItemBase#itunes_image= RSS::Maker::ItemsBase::ItemBase#itunes_image RSS::Maker::ItemsBase::ItemBase#itunes_keywords= RSS::Maker::ItemsBase::ItemBase#itunes_keywords RSS::Maker::ItemsBase::ItemBase#itunes_name= RSS::Maker::ItemsBase::ItemBase#itunes_name RSS::Maker::ItemsBase::ItemBase#itunes_season= RSS::Maker::ItemsBase::ItemBase#itunes_season RSS::Maker::ItemsBase::ItemBase#itunes_subtitle= RSS::Maker::ItemsBase::ItemBase#itunes_subtitle RSS::Maker::ItemsBase::ItemBase#itunes_summary= RSS::Maker::ItemsBase::ItemBase#itunes_summary RSS::Maker::ItemsBase::ItemBase#itunes_title= RSS::Maker::ItemsBase::ItemBase#itunes_title RSS::Maker::ItemsBase::ItemBase#link= RSS::Maker::ItemsBase::ItemBase#link RSS::Maker::ItemsBase::ItemBase#pubDate= RSS::Maker::ItemsBase::ItemBase#pubDate RSS::Maker::ItemsBase::ItemBase#published= RSS::Maker::ItemsBase::ItemBase#published RSS::Maker::ItemsBase::ItemBase#rights= RSS::Maker::ItemsBase::ItemBase#rights RSS::Maker::ItemsBase::ItemBase#slash_comments= RSS::Maker::ItemsBase::ItemBase#slash_comments RSS::Maker::ItemsBase::ItemBase#slash_department= RSS::Maker::ItemsBase::ItemBase#slash_department RSS::Maker::ItemsBase::ItemBase#slash_hit_parade= RSS::Maker::ItemsBase::ItemBase#slash_hit_parade RSS::Maker::ItemsBase::ItemBase#slash_hit_parades= RSS::Maker::ItemsBase::ItemBase#slash_hit_parades RSS::Maker::ItemsBase::ItemBase#slash_section= RSS::Maker::ItemsBase::ItemBase#slash_section RSS::Maker::ItemsBase::ItemBase#summary= RSS::Maker::ItemsBase::ItemBase#summary RSS::Maker::ItemsBase::ItemBase#title= RSS::Maker::ItemsBase::ItemBase#title RSS::Maker::ItemsBase::ItemBase#trackback_about= RSS::Maker::ItemsBase::ItemBase#trackback_about RSS::Maker::ItemsBase::ItemBase#trackback_ping= RSS::Maker::ItemsBase::ItemBase#trackback_ping RSS::Maker::ItemsBase::ItemBase#updated= RSS::Maker::ItemsBase::ItemBase#updated RSS::Maker::ItemsBase::ItemBase#<=> RSS::Maker::ItemsBase::ItemBase#authors RSS::Maker::ItemsBase::ItemBase#categories RSS::Maker::ItemsBase::ItemBase#content RSS::Maker::ItemsBase::ItemBase#contributors RSS::Maker::ItemsBase::ItemBase#enclosure RSS::Maker::ItemsBase::ItemBase#guid RSS::Maker::ItemsBase::ItemBase#image_item RSS::Maker::ItemsBase::ItemBase#itunes_block? RSS::Maker::ItemsBase::ItemBase#itunes_explicit? RSS::Maker::ItemsBase::ItemBase#links RSS::Maker::ItemsBase::ItemBase#setup_content_encoded RSS::Maker::ItemsBase::ItemBase#setup_itunes_author RSS::Maker::ItemsBase::ItemBase#setup_itunes_block RSS::Maker::ItemsBase::ItemBase#setup_itunes_email RSS::Maker::ItemsBase::ItemBase#setup_itunes_episode RSS::Maker::ItemsBase::ItemBase#setup_itunes_episodeType RSS::Maker::ItemsBase::ItemBase#setup_itunes_explicit RSS::Maker::ItemsBase::ItemBase#setup_itunes_keywords RSS::Maker::ItemsBase::ItemBase#setup_itunes_name RSS::Maker::ItemsBase::ItemBase#setup_itunes_season RSS::Maker::ItemsBase::ItemBase#setup_itunes_subtitle RSS::Maker::ItemsBase::ItemBase#setup_itunes_summary RSS::Maker::ItemsBase::ItemBase#setup_itunes_title RSS::Maker::ItemsBase::ItemBase#setup_slash_comments RSS::Maker::ItemsBase::ItemBase#setup_slash_department RSS::Maker::ItemsBase::ItemBase#setup_slash_hit_parade RSS::Maker::ItemsBase::ItemBase#setup_slash_section RSS::Maker::ItemsBase::ItemBase#setup_trackback_ping RSS::Maker::ItemsBase::ItemBase#source RSS::Maker::ItemsBase::ItemBase#taxo_topics RSS::Maker::ItemsBase::ItemBase#trackback_abouts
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
maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Items::Item.new(maker)
p [:receiver, x.class]
p [:before, :author, field_value(x.author)]
v = "A & <B>"
x.author = v
p [:after, :author, field_value(x.author), x.author.equal?(v)]
p [:before, :comments, field_value(x.comments)]
v = "A & <B>"
x.comments = v
p [:after, :comments, field_value(x.comments), x.comments.equal?(v)]
p [:before, :content_encoded, field_value(x.content_encoded)]
v = "A & <B>"
x.content_encoded = v
p [:after, :content_encoded, field_value(x.content_encoded), x.content_encoded.equal?(v)]
p [:before, :contributor, field_value(x.contributor)]
v = "A & <B>"
x.contributor = v
p [:after, :contributor, field_value(x.contributor), x.contributor.equal?(v)]
p [:before, :date, field_value(x.date)]
v = Time.utc(2024,2,29)
x.date = v
p [:after, :date, field_value(x.date), x.date.equal?(v)]
p [:before, :description, field_value(x.description)]
v = "A & <B>"
x.description = v
p [:after, :description, field_value(x.description), x.description.equal?(v)]
p [:before, :id, field_value(x.id)]
v = "https://example.invalid/x?a=1&b=2"
x.id = v
p [:after, :id, field_value(x.id), x.id.equal?(v)]
p [:before, :itunes_author, field_value(x.itunes_author)]
v = "A & <B>"
x.itunes_author = v
p [:after, :itunes_author, field_value(x.itunes_author), x.itunes_author.equal?(v)]
p [:before, :itunes_block, field_value(x.itunes_block)]
v = "yes"
x.itunes_block = v
p [:after, :itunes_block, field_value(x.itunes_block), x.itunes_block.equal?(v)]
p [:before, :itunes_duration, field_value(x.itunes_duration)]
v = "03:02"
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
v = "https://example.invalid/pic"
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
p [:before, :published, field_value(x.published)]
v = Time.utc(2024,2,29)
x.published = v
p [:after, :published, field_value(x.published), x.published.equal?(v)]
p [:before, :rights, field_value(x.rights)]
v = "A & <B>"
x.rights = v
p [:after, :rights, field_value(x.rights), x.rights.equal?(v)]
p [:before, :slash_comments, field_value(x.slash_comments)]
v = 3
x.slash_comments = v
p [:after, :slash_comments, field_value(x.slash_comments), x.slash_comments.equal?(v)]
p [:before, :slash_department, field_value(x.slash_department)]
v = "A & <B>"
x.slash_department = v
p [:after, :slash_department, field_value(x.slash_department), x.slash_department.equal?(v)]
p [:before, :slash_hit_parade, field_value(x.slash_hit_parade)]
v = "1,2,3"
x.slash_hit_parade = v
p [:after, :slash_hit_parade, field_value(x.slash_hit_parade), x.slash_hit_parade.equal?(v)]
p [:before, :slash_hit_parades, field_value(x.slash_hit_parades)]
v = [1, 2, 3]
x.slash_hit_parades = v
p [:after, :slash_hit_parades, field_value(x.slash_hit_parades), x.slash_hit_parades.equal?(v)]
p [:before, :slash_section, field_value(x.slash_section)]
v = "A & <B>"
x.slash_section = v
p [:after, :slash_section, field_value(x.slash_section), x.slash_section.equal?(v)]
p [:before, :summary, field_value(x.summary)]
v = "A & <B>"
x.summary = v
p [:after, :summary, field_value(x.summary), x.summary.equal?(v)]
p [:before, :title, field_value(x.title)]
v = "A & <B>"
x.title = v
p [:after, :title, field_value(x.title), x.title.equal?(v)]
p [:before, :trackback_about, field_value(x.trackback_about)]
x.trackback_abouts.new_about
v = "https://example.invalid/x?a=1&b=2"
x.trackback_about = v
p [:after, :trackback_about, field_value(x.trackback_about), x.trackback_about.equal?(v)]
p [:before, :trackback_ping, field_value(x.trackback_ping)]
v = "https://example.invalid/x?a=1&b=2"
x.trackback_ping = v
p [:after, :trackback_ping, field_value(x.trackback_ping), x.trackback_ping.equal?(v)]
p [:before, :updated, field_value(x.updated)]
v = Time.utc(2024,2,29)
x.updated = v
p [:after, :updated, field_value(x.updated), x.updated.equal?(v)]
p [:order, x <=> x]
p [:authors, field_value(x.authors)]
p [:categories, field_value(x.categories)]
p [:content, field_value(x.content)]
p [:contributors, field_value(x.contributors)]
p [:enclosure, field_value(x.enclosure)]
p [:guid, field_value(x.guid)]
p [:image_item, field_value(x.image_item)]
p [:itunes_block?, field_value(x.itunes_block?)]
p [:itunes_explicit?, field_value(x.itunes_explicit?)]
p [:links, field_value(x.links)]
dest = RSS::Rss::Channel::Item.new
x.setup_content_encoded(nil, dest)
p [:setup_content_encoded, field_value(dest.content_encoded)]
dest = RSS::Rss::Channel::Item.new
x.setup_itunes_author(nil, dest)
p [:setup_itunes_author, field_value(dest.itunes_author)]
dest = RSS::Rss::Channel::Item.new
x.setup_itunes_block(nil, dest)
p [:setup_itunes_block, field_value(dest.itunes_block)]
dest = RSS::Rss::Channel::Item.new
x.setup_itunes_email(nil, dest)
p [:setup_itunes_email, field_value(dest.itunes_email)]
dest = RSS::Rss::Channel::Item.new
x.setup_itunes_episode(nil, dest)
p [:setup_itunes_episode, field_value(dest.itunes_episode)]
dest = RSS::Rss::Channel::Item.new
x.setup_itunes_episodeType(nil, dest)
p [:setup_itunes_episodeType, field_value(dest.itunes_episodeType)]
dest = RSS::Rss::Channel::Item.new
x.setup_itunes_explicit(nil, dest)
p [:setup_itunes_explicit, field_value(dest.itunes_explicit)]
dest = RSS::Rss::Channel::Item.new
x.setup_itunes_keywords(nil, dest)
p [:setup_itunes_keywords, field_value(dest.itunes_keywords)]
dest = RSS::Rss::Channel::Item.new
x.setup_itunes_name(nil, dest)
p [:setup_itunes_name, field_value(dest.itunes_name)]
dest = RSS::Rss::Channel::Item.new
x.setup_itunes_season(nil, dest)
p [:setup_itunes_season, field_value(dest.itunes_season)]
dest = RSS::Rss::Channel::Item.new
x.setup_itunes_subtitle(nil, dest)
p [:setup_itunes_subtitle, field_value(dest.itunes_subtitle)]
dest = RSS::Rss::Channel::Item.new
x.setup_itunes_summary(nil, dest)
p [:setup_itunes_summary, field_value(dest.itunes_summary)]
dest = RSS::Rss::Channel::Item.new
x.setup_itunes_title(nil, dest)
p [:setup_itunes_title, field_value(dest.itunes_title)]
dest = RSS::RDF::Item.new
x.setup_slash_comments(nil, dest)
p [:setup_slash_comments, field_value(dest.slash_comments)]
dest = RSS::RDF::Item.new
x.setup_slash_department(nil, dest)
p [:setup_slash_department, field_value(dest.slash_department)]
dest = RSS::RDF::Item.new
x.setup_slash_hit_parade(nil, dest)
p [:setup_slash_hit_parade, field_value(dest.slash_hit_parade)]
dest = RSS::RDF::Item.new
x.setup_slash_section(nil, dest)
p [:setup_slash_section, field_value(dest.slash_section)]
dest = RSS::Rss::Channel::Item.new
x.setup_trackback_ping(nil, dest)
p [:setup_trackback_ping, field_value(dest.trackback_ping)]
p [:source, field_value(x.source)]
p [:taxo_topics, field_value(x.taxo_topics)]
p [:trackback_abouts, field_value(x.trackback_abouts)]
