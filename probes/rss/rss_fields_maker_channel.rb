# targets: RSS::Maker::ChannelBase#about= RSS::Maker::ChannelBase#about RSS::Maker::ChannelBase#author= RSS::Maker::ChannelBase#author RSS::Maker::ChannelBase#contributor= RSS::Maker::ChannelBase#contributor RSS::Maker::ChannelBase#copyright= RSS::Maker::ChannelBase#copyright RSS::Maker::ChannelBase#date= RSS::Maker::ChannelBase#date RSS::Maker::ChannelBase#description= RSS::Maker::ChannelBase#description RSS::Maker::ChannelBase#docs= RSS::Maker::ChannelBase#docs RSS::Maker::ChannelBase#generator= RSS::Maker::ChannelBase#generator RSS::Maker::ChannelBase#icon= RSS::Maker::ChannelBase#icon RSS::Maker::ChannelBase#id= RSS::Maker::ChannelBase#id RSS::Maker::ChannelBase#itunes_author= RSS::Maker::ChannelBase#itunes_author RSS::Maker::ChannelBase#itunes_block= RSS::Maker::ChannelBase#itunes_block RSS::Maker::ChannelBase#itunes_category= RSS::Maker::ChannelBase#itunes_category RSS::Maker::ChannelBase#itunes_explicit= RSS::Maker::ChannelBase#itunes_explicit RSS::Maker::ChannelBase#itunes_image= RSS::Maker::ChannelBase#itunes_image RSS::Maker::ChannelBase#itunes_keywords= RSS::Maker::ChannelBase#itunes_keywords RSS::Maker::ChannelBase#itunes_new_feed_url= RSS::Maker::ChannelBase#itunes_new_feed_url RSS::Maker::ChannelBase#itunes_subtitle= RSS::Maker::ChannelBase#itunes_subtitle RSS::Maker::ChannelBase#itunes_summary= RSS::Maker::ChannelBase#itunes_summary RSS::Maker::ChannelBase#itunes_title= RSS::Maker::ChannelBase#itunes_title RSS::Maker::ChannelBase#itunes_type= RSS::Maker::ChannelBase#itunes_type RSS::Maker::ChannelBase#language= RSS::Maker::ChannelBase#language RSS::Maker::ChannelBase#lastBuildDate= RSS::Maker::ChannelBase#lastBuildDate RSS::Maker::ChannelBase#link= RSS::Maker::ChannelBase#link RSS::Maker::ChannelBase#logo= RSS::Maker::ChannelBase#logo RSS::Maker::ChannelBase#managingEditor= RSS::Maker::ChannelBase#managingEditor RSS::Maker::ChannelBase#pubDate= RSS::Maker::ChannelBase#pubDate RSS::Maker::ChannelBase#rating= RSS::Maker::ChannelBase#rating RSS::Maker::ChannelBase#rights= RSS::Maker::ChannelBase#rights RSS::Maker::ChannelBase#subtitle= RSS::Maker::ChannelBase#subtitle RSS::Maker::ChannelBase#sy_updateBase= RSS::Maker::ChannelBase#sy_updateBase RSS::Maker::ChannelBase#sy_updateFrequency= RSS::Maker::ChannelBase#sy_updateFrequency RSS::Maker::ChannelBase#sy_updatePeriod= RSS::Maker::ChannelBase#sy_updatePeriod RSS::Maker::ChannelBase#title= RSS::Maker::ChannelBase#title RSS::Maker::ChannelBase#ttl= RSS::Maker::ChannelBase#ttl RSS::Maker::ChannelBase#updated= RSS::Maker::ChannelBase#updated RSS::Maker::ChannelBase#webMaster= RSS::Maker::ChannelBase#webMaster RSS::Maker::ChannelBase#authors RSS::Maker::ChannelBase#categories RSS::Maker::ChannelBase#cloud RSS::Maker::ChannelBase#contributors RSS::Maker::ChannelBase#image_favicon RSS::Maker::ChannelBase#itunes_block? RSS::Maker::ChannelBase#itunes_categories RSS::Maker::ChannelBase#itunes_explicit? RSS::Maker::ChannelBase#itunes_owner RSS::Maker::ChannelBase#links RSS::Maker::ChannelBase#new_itunes_category RSS::Maker::ChannelBase#setup_itunes_author RSS::Maker::ChannelBase#setup_itunes_block RSS::Maker::ChannelBase#setup_itunes_explicit RSS::Maker::ChannelBase#setup_itunes_keywords RSS::Maker::ChannelBase#setup_itunes_new_feed_url RSS::Maker::ChannelBase#setup_itunes_subtitle RSS::Maker::ChannelBase#setup_itunes_summary RSS::Maker::ChannelBase#setup_itunes_title RSS::Maker::ChannelBase#setup_itunes_type RSS::Maker::ChannelBase#setup_sy_updateBase RSS::Maker::ChannelBase#setup_sy_updateFrequency RSS::Maker::ChannelBase#setup_sy_updatePeriod RSS::Maker::ChannelBase#skipDays RSS::Maker::ChannelBase#skipHours RSS::Maker::ChannelBase#taxo_topics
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
x = RSS::Maker::RSS20::Channel.new(maker)
p [:receiver, x.class]
p [:before, :about, field_value(x.about)]
v = "https://example.invalid/x?a=1&b=2"
x.about = v
p [:after, :about, field_value(x.about), x.about.equal?(v)]
p [:before, :author, field_value(x.author)]
v = "A & <B>"
x.author = v
p [:after, :author, field_value(x.author), x.author.equal?(v)]
p [:before, :contributor, field_value(x.contributor)]
v = "A & <B>"
x.contributor = v
p [:after, :contributor, field_value(x.contributor), x.contributor.equal?(v)]
p [:before, :copyright, field_value(x.copyright)]
v = "A & <B>"
x.copyright = v
p [:after, :copyright, field_value(x.copyright), x.copyright.equal?(v)]
p [:before, :date, field_value(x.date)]
v = Time.utc(2024,2,29)
x.date = v
p [:after, :date, field_value(x.date), x.date.equal?(v)]
p [:before, :description, field_value(x.description)]
v = "A & <B>"
x.description = v
p [:after, :description, field_value(x.description), x.description.equal?(v)]
p [:before, :docs, field_value(x.docs)]
v = "A & <B>"
x.docs = v
p [:after, :docs, field_value(x.docs), x.docs.equal?(v)]
p [:before, :generator, field_value(x.generator)]
v = "A & <B>"
x.generator = v
p [:after, :generator, field_value(x.generator), x.generator.equal?(v)]
p [:before, :icon, field_value(x.icon)]
v = "A & <B>"
x.icon = v
p [:after, :icon, field_value(x.icon), x.icon.equal?(v)]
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
p [:before, :itunes_category, field_value(x.itunes_category)]
x.new_itunes_category("Music")
v = "A & <B>"
x.itunes_category = v
p [:after, :itunes_category, field_value(x.itunes_category), x.itunes_category.equal?(v)]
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
p [:before, :itunes_new_feed_url, field_value(x.itunes_new_feed_url)]
v = "https://example.invalid/x?a=1&b=2"
x.itunes_new_feed_url = v
p [:after, :itunes_new_feed_url, field_value(x.itunes_new_feed_url), x.itunes_new_feed_url.equal?(v)]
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
p [:before, :itunes_type, field_value(x.itunes_type)]
v = "serial"
x.itunes_type = v
p [:after, :itunes_type, field_value(x.itunes_type), x.itunes_type.equal?(v)]
p [:before, :language, field_value(x.language)]
v = "en"
x.language = v
p [:after, :language, field_value(x.language), x.language.equal?(v)]
p [:before, :lastBuildDate, field_value(x.lastBuildDate)]
v = Time.utc(2024,2,29)
x.lastBuildDate = v
p [:after, :lastBuildDate, field_value(x.lastBuildDate), x.lastBuildDate.equal?(v)]
p [:before, :link, field_value(x.link)]
v = "https://example.invalid/x?a=1&b=2"
x.link = v
p [:after, :link, field_value(x.link), x.link.equal?(v)]
p [:before, :logo, field_value(x.logo)]
v = "A & <B>"
x.logo = v
p [:after, :logo, field_value(x.logo), x.logo.equal?(v)]
p [:before, :managingEditor, field_value(x.managingEditor)]
v = "A & <B>"
x.managingEditor = v
p [:after, :managingEditor, field_value(x.managingEditor), x.managingEditor.equal?(v)]
p [:before, :pubDate, field_value(x.pubDate)]
v = Time.utc(2024,2,29)
x.pubDate = v
p [:after, :pubDate, field_value(x.pubDate), x.pubDate.equal?(v)]
p [:before, :rating, field_value(x.rating)]
v = "A & <B>"
x.rating = v
p [:after, :rating, field_value(x.rating), x.rating.equal?(v)]
p [:before, :rights, field_value(x.rights)]
v = "A & <B>"
x.rights = v
p [:after, :rights, field_value(x.rights), x.rights.equal?(v)]
p [:before, :subtitle, field_value(x.subtitle)]
v = "A & <B>"
x.subtitle = v
p [:after, :subtitle, field_value(x.subtitle), x.subtitle.equal?(v)]
p [:before, :sy_updateBase, field_value(x.sy_updateBase)]
v = Time.utc(2024,2,29)
x.sy_updateBase = v
p [:after, :sy_updateBase, field_value(x.sy_updateBase), x.sy_updateBase.equal?(v)]
p [:before, :sy_updateFrequency, field_value(x.sy_updateFrequency)]
v = 3
x.sy_updateFrequency = v
p [:after, :sy_updateFrequency, field_value(x.sy_updateFrequency), x.sy_updateFrequency.equal?(v)]
p [:before, :sy_updatePeriod, field_value(x.sy_updatePeriod)]
v = "daily"
x.sy_updatePeriod = v
p [:after, :sy_updatePeriod, field_value(x.sy_updatePeriod), x.sy_updatePeriod.equal?(v)]
p [:before, :title, field_value(x.title)]
v = "A & <B>"
x.title = v
p [:after, :title, field_value(x.title), x.title.equal?(v)]
p [:before, :ttl, field_value(x.ttl)]
v = 3
x.ttl = v
p [:after, :ttl, field_value(x.ttl), x.ttl.equal?(v)]
p [:before, :updated, field_value(x.updated)]
v = Time.utc(2024,2,29)
x.updated = v
p [:after, :updated, field_value(x.updated), x.updated.equal?(v)]
p [:before, :webMaster, field_value(x.webMaster)]
v = "A & <B>"
x.webMaster = v
p [:after, :webMaster, field_value(x.webMaster), x.webMaster.equal?(v)]
p [:authors, field_value(x.authors)]
p [:categories, field_value(x.categories)]
p [:cloud, field_value(x.cloud)]
p [:contributors, field_value(x.contributors)]
p [:image_favicon, field_value(x.image_favicon)]
p [:itunes_block?, field_value(x.itunes_block?)]
p [:itunes_categories, field_value(x.itunes_categories)]
p [:itunes_explicit?, field_value(x.itunes_explicit?)]
p [:itunes_owner, field_value(x.itunes_owner)]
p [:links, field_value(x.links)]
p [:new_category, x.new_itunes_category("Art").text]
dest = RSS::Rss::Channel.new
x.setup_itunes_author(nil, dest)
p [:setup_itunes_author, field_value(dest.itunes_author)]
dest = RSS::Rss::Channel.new
x.setup_itunes_block(nil, dest)
p [:setup_itunes_block, field_value(dest.itunes_block)]
dest = RSS::Rss::Channel.new
x.setup_itunes_explicit(nil, dest)
p [:setup_itunes_explicit, field_value(dest.itunes_explicit)]
dest = RSS::Rss::Channel.new
x.setup_itunes_keywords(nil, dest)
p [:setup_itunes_keywords, field_value(dest.itunes_keywords)]
dest = RSS::Rss::Channel.new
x.setup_itunes_new_feed_url(nil, dest)
p [:setup_itunes_new_feed_url, field_value(dest.itunes_new_feed_url)]
dest = RSS::Rss::Channel.new
x.setup_itunes_subtitle(nil, dest)
p [:setup_itunes_subtitle, field_value(dest.itunes_subtitle)]
dest = RSS::Rss::Channel.new
x.setup_itunes_summary(nil, dest)
p [:setup_itunes_summary, field_value(dest.itunes_summary)]
dest = RSS::Rss::Channel.new
x.setup_itunes_title(nil, dest)
p [:setup_itunes_title, field_value(dest.itunes_title)]
dest = RSS::Rss::Channel.new
x.setup_itunes_type(nil, dest)
p [:setup_itunes_type, field_value(dest.itunes_type)]
dest = RSS::RDF::Channel.new
x.setup_sy_updateBase(nil, dest)
p [:setup_sy_updateBase, field_value(dest.sy_updateBase)]
dest = RSS::RDF::Channel.new
x.setup_sy_updateFrequency(nil, dest)
p [:setup_sy_updateFrequency, field_value(dest.sy_updateFrequency)]
dest = RSS::RDF::Channel.new
x.setup_sy_updatePeriod(nil, dest)
p [:setup_sy_updatePeriod, field_value(dest.sy_updatePeriod)]
p [:skipDays, field_value(x.skipDays)]
p [:skipHours, field_value(x.skipHours)]
p [:taxo_topics, field_value(x.taxo_topics)]
