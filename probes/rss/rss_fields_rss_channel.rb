# targets: RSS::Rss::Channel#category= RSS::Rss::Channel#category RSS::Rss::Channel#set_category RSS::Rss::Channel#cloud= RSS::Rss::Channel#cloud RSS::Rss::Channel#copyright= RSS::Rss::Channel#copyright RSS::Rss::Channel#date= RSS::Rss::Channel#date RSS::Rss::Channel#date_without_dc_date= RSS::Rss::Channel#description= RSS::Rss::Channel#description RSS::Rss::Channel#docs= RSS::Rss::Channel#docs RSS::Rss::Channel#generator= RSS::Rss::Channel#generator RSS::Rss::Channel#image= RSS::Rss::Channel#image RSS::Rss::Channel#item= RSS::Rss::Channel#item RSS::Rss::Channel#set_item RSS::Rss::Channel#itunes_author= RSS::Rss::Channel#itunes_author RSS::Rss::Channel#itunes_block= RSS::Rss::Channel#itunes_block RSS::Rss::Channel#itunes_category= RSS::Rss::Channel#itunes_category RSS::Rss::Channel#set_itunes_category RSS::Rss::Channel#itunes_explicit= RSS::Rss::Channel#itunes_explicit RSS::Rss::Channel#itunes_image= RSS::Rss::Channel#itunes_image RSS::Rss::Channel#itunes_keywords= RSS::Rss::Channel#itunes_keywords RSS::Rss::Channel#itunes_new_feed_url= RSS::Rss::Channel#itunes_new_feed_url RSS::Rss::Channel#itunes_owner= RSS::Rss::Channel#itunes_owner RSS::Rss::Channel#itunes_subtitle= RSS::Rss::Channel#itunes_subtitle RSS::Rss::Channel#itunes_summary= RSS::Rss::Channel#itunes_summary RSS::Rss::Channel#itunes_title= RSS::Rss::Channel#itunes_title RSS::Rss::Channel#itunes_type= RSS::Rss::Channel#itunes_type RSS::Rss::Channel#language= RSS::Rss::Channel#language RSS::Rss::Channel#lastBuildDate= RSS::Rss::Channel#lastBuildDate RSS::Rss::Channel#link= RSS::Rss::Channel#link RSS::Rss::Channel#managingEditor= RSS::Rss::Channel#managingEditor RSS::Rss::Channel#pubDate= RSS::Rss::Channel#pubDate RSS::Rss::Channel#rating= RSS::Rss::Channel#rating RSS::Rss::Channel#skipDays= RSS::Rss::Channel#skipDays RSS::Rss::Channel#skipHours= RSS::Rss::Channel#skipHours RSS::Rss::Channel#textInput= RSS::Rss::Channel#textInput RSS::Rss::Channel#title= RSS::Rss::Channel#title RSS::Rss::Channel#ttl= RSS::Rss::Channel#ttl RSS::Rss::Channel#webMaster= RSS::Rss::Channel#webMaster RSS::Rss::Channel#categories RSS::Rss::Channel#items RSS::Rss::Channel#itunes_block? RSS::Rss::Channel#itunes_categories RSS::Rss::Channel#itunes_explicit? RSS::Rss::Channel#itunes_keywords_content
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
x = RSS::Rss::Channel.new
p [:receiver, x.class]
p [:before, :category, field_value(x.category)]
v = RSS::Rss::Channel::Item::Category.new
x.category = v
p [:after, :category, field_value(x.category), x.category.equal?(v)]
x.set_category(RSS::Rss::Channel::Item::Category.new)
p [:again, :category, field_value(x.category)]
p [:before, :cloud, field_value(x.cloud)]
v = RSS::Rss::Channel::Cloud.new
x.cloud = v
p [:after, :cloud, field_value(x.cloud), x.cloud.equal?(v)]
p [:before, :copyright, field_value(x.copyright)]
v = "A & <B>"
x.copyright = v
p [:after, :copyright, field_value(x.copyright), x.copyright.equal?(v)]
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
p [:before, :docs, field_value(x.docs)]
v = "A & <B>"
x.docs = v
p [:after, :docs, field_value(x.docs), x.docs.equal?(v)]
p [:before, :generator, field_value(x.generator)]
v = "A & <B>"
x.generator = v
p [:after, :generator, field_value(x.generator), x.generator.equal?(v)]
p [:before, :image, field_value(x.image)]
v = RSS::Rss::Channel::Image.new
x.image = v
p [:after, :image, field_value(x.image), x.image.equal?(v)]
p [:before, :item, field_value(x.item)]
v = RSS::Rss::Channel::Item.new
x.item = v
p [:after, :item, field_value(x.item), x.item.equal?(v)]
x.set_item(RSS::Rss::Channel::Item.new)
p [:again, :item, field_value(x.item)]
p [:before, :itunes_author, field_value(x.itunes_author)]
v = "A & <B>"
x.itunes_author = v
p [:after, :itunes_author, field_value(x.itunes_author), x.itunes_author.equal?(v)]
p [:before, :itunes_block, field_value(x.itunes_block)]
v = "yes"
x.itunes_block = v
p [:after, :itunes_block, field_value(x.itunes_block), x.itunes_block.equal?(v)]
p [:before, :itunes_category, field_value(x.itunes_category)]
v = RSS::ITunesChannelModel::ITunesCategory.new
x.itunes_category = v
p [:after, :itunes_category, field_value(x.itunes_category), x.itunes_category.equal?(v)]
x.set_itunes_category(RSS::ITunesChannelModel::ITunesCategory.new)
p [:again, :itunes_category, field_value(x.itunes_category)]
p [:before, :itunes_explicit, field_value(x.itunes_explicit)]
v = "yes"
x.itunes_explicit = v
p [:after, :itunes_explicit, field_value(x.itunes_explicit), x.itunes_explicit.equal?(v)]
p [:before, :itunes_image, field_value(x.itunes_image)]
v = RSS::ITunesChannelModel::ITunesImage.new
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
p [:before, :itunes_owner, field_value(x.itunes_owner)]
v = RSS::ITunesChannelModel::ITunesOwner.new
x.itunes_owner = v
p [:after, :itunes_owner, field_value(x.itunes_owner), x.itunes_owner.equal?(v)]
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
p [:before, :skipDays, field_value(x.skipDays)]
v = RSS::Rss::Channel::SkipDays.new
x.skipDays = v
p [:after, :skipDays, field_value(x.skipDays), x.skipDays.equal?(v)]
p [:before, :skipHours, field_value(x.skipHours)]
v = RSS::Rss::Channel::SkipHours.new
x.skipHours = v
p [:after, :skipHours, field_value(x.skipHours), x.skipHours.equal?(v)]
p [:before, :textInput, field_value(x.textInput)]
v = RSS::Rss::Channel::TextInput.new
x.textInput = v
p [:after, :textInput, field_value(x.textInput), x.textInput.equal?(v)]
p [:before, :title, field_value(x.title)]
v = "A & <B>"
x.title = v
p [:after, :title, field_value(x.title), x.title.equal?(v)]
p [:before, :ttl, field_value(x.ttl)]
v = 3
x.ttl = v
p [:after, :ttl, field_value(x.ttl), x.ttl.equal?(v)]
p [:before, :webMaster, field_value(x.webMaster)]
v = "A & <B>"
x.webMaster = v
p [:after, :webMaster, field_value(x.webMaster), x.webMaster.equal?(v)]
p [:categories, field_value(x.categories)]
p [:items, field_value(x.items)]
p [:itunes_block?, field_value(x.itunes_block?)]
p [:itunes_categories, field_value(x.itunes_categories)]
p [:itunes_explicit?, field_value(x.itunes_explicit?)]
p [:itunes_keywords_content, field_value(x.itunes_keywords_content)]
