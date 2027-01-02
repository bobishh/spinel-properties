# targets: RSS::RDF::Image#about= RSS::RDF::Image#about RSS::RDF::Image#date= RSS::RDF::Image#date RSS::RDF::Image#link= RSS::RDF::Image#link RSS::RDF::Image#title= RSS::RDF::Image#title RSS::RDF::Image#url= RSS::RDF::Image#url RSS::RDF::Image.required_uri RSS::RDF::Item#about= RSS::RDF::Item#about RSS::RDF::Item#content_encoded= RSS::RDF::Item#content_encoded RSS::RDF::Item#date= RSS::RDF::Item#date RSS::RDF::Item#description= RSS::RDF::Item#description RSS::RDF::Item#image_item= RSS::RDF::Item#image_item RSS::RDF::Item#link= RSS::RDF::Item#link RSS::RDF::Item#slash_comments= RSS::RDF::Item#slash_comments RSS::RDF::Item#slash_department= RSS::RDF::Item#slash_department RSS::RDF::Item#slash_hit_parade= RSS::RDF::Item#slash_hit_parade RSS::RDF::Item#slash_section= RSS::RDF::Item#slash_section RSS::RDF::Item#taxo_topics= RSS::RDF::Item#taxo_topics RSS::RDF::Item#title= RSS::RDF::Item#title RSS::RDF::Item#trackback_about= RSS::RDF::Item#trackback_about RSS::RDF::Item#set_trackback_about RSS::RDF::Item#trackback_ping= RSS::RDF::Item#trackback_ping RSS::RDF::Item#slash_hit_parade_content RSS::RDF::Item#slash_hit_parades RSS::RDF::Item#trackback_abouts RSS::RDF::Item.required_uri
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
x = RSS::RDF::Image.new
p [:receiver, x.class]
p [:before, :about, field_value(x.about)]
v = "https://example.invalid/x?a=1&b=2"
x.about = v
p [:after, :about, field_value(x.about), x.about.equal?(v)]
p [:before, :date, field_value(x.date)]
v = Time.utc(2024,2,29)
x.date = v
p [:after, :date, field_value(x.date), x.date.equal?(v)]
p [:before, :link, field_value(x.link)]
v = "https://example.invalid/x?a=1&b=2"
x.link = v
p [:after, :link, field_value(x.link), x.link.equal?(v)]
p [:before, :title, field_value(x.title)]
v = "A & <B>"
x.title = v
p [:after, :title, field_value(x.title), x.title.equal?(v)]
p [:before, :url, field_value(x.url)]
v = "https://example.invalid/x?a=1&b=2"
x.url = v
p [:after, :url, field_value(x.url), x.url.equal?(v)]
p [:required_uri, RSS::RDF::Image.required_uri]

x = RSS::RDF::Item.new
p [:receiver, x.class]
p [:before, :about, field_value(x.about)]
v = "https://example.invalid/x?a=1&b=2"
x.about = v
p [:after, :about, field_value(x.about), x.about.equal?(v)]
p [:before, :content_encoded, field_value(x.content_encoded)]
v = "A & <B>"
x.content_encoded = v
p [:after, :content_encoded, field_value(x.content_encoded), x.content_encoded.equal?(v)]
p [:before, :date, field_value(x.date)]
v = Time.utc(2024,2,29)
x.date = v
p [:after, :date, field_value(x.date), x.date.equal?(v)]
p [:before, :description, field_value(x.description)]
v = "A & <B>"
x.description = v
p [:after, :description, field_value(x.description), x.description.equal?(v)]
p [:before, :image_item, field_value(x.image_item)]
v = RSS::ImageItemModel::ImageItem.new
x.image_item = v
p [:after, :image_item, field_value(x.image_item), x.image_item.equal?(v)]
p [:before, :link, field_value(x.link)]
v = "https://example.invalid/x?a=1&b=2"
x.link = v
p [:after, :link, field_value(x.link), x.link.equal?(v)]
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
p [:before, :slash_section, field_value(x.slash_section)]
v = "A & <B>"
x.slash_section = v
p [:after, :slash_section, field_value(x.slash_section), x.slash_section.equal?(v)]
p [:before, :taxo_topics, field_value(x.taxo_topics)]
v = RSS::TaxonomyTopicsModel::TaxonomyTopics.new
x.taxo_topics = v
p [:after, :taxo_topics, field_value(x.taxo_topics), x.taxo_topics.equal?(v)]
p [:before, :title, field_value(x.title)]
v = "A & <B>"
x.title = v
p [:after, :title, field_value(x.title), x.title.equal?(v)]
p [:before, :trackback_about, field_value(x.trackback_about)]
v = RSS::TrackBackModel10::TrackBackAbout.new
x.trackback_about = v
p [:after, :trackback_about, field_value(x.trackback_about), x.trackback_about.equal?(v)]
x.set_trackback_about(RSS::TrackBackModel10::TrackBackAbout.new)
p [:again, :trackback_about, field_value(x.trackback_about)]
p [:before, :trackback_ping, field_value(x.trackback_ping)]
v = RSS::TrackBackModel10::TrackBackPing.new
x.trackback_ping = v
p [:after, :trackback_ping, field_value(x.trackback_ping), x.trackback_ping.equal?(v)]
p [:slash_hit_parade_content, field_value(x.slash_hit_parade_content)]
p [:slash_hit_parades, field_value(x.slash_hit_parades)]
p [:trackback_abouts, field_value(x.trackback_abouts)]
p [:required_uri, RSS::RDF::Item.required_uri]
