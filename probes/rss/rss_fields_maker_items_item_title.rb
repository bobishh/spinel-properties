# targets: RSS::Maker::ItemsBase::ItemBase::TitleBase#content= RSS::Maker::ItemsBase::ItemBase::TitleBase#content RSS::Maker::ItemsBase::ItemBase::TitleBase#type= RSS::Maker::ItemsBase::ItemBase::TitleBase#type RSS::Maker::ItemsBase::ItemBase::TitleBase#xhtml RSS::Maker::ItemsBase::ItemBase::TitleBase#xml_content RSS::Maker::RSSBase#encoding RSS::Maker::RSSBase#standalone= RSS::Maker::RSSBase#standalone RSS::Maker::RSSBase#taxo_topic= RSS::Maker::RSSBase#taxo_topic RSS::Maker::RSSBase#version= RSS::Maker::RSSBase#version RSS::Maker::RSSBase#channel RSS::Maker::RSSBase#feed_version RSS::Maker::RSSBase#image RSS::Maker::RSSBase#items RSS::Maker::RSSBase#rss_version RSS::Maker::RSSBase#taxo_topics RSS::Maker::RSSBase#textinput RSS::Maker::RSSBase#xml_stylesheets RSS::Maker::TaxonomyTopicModel::TaxonomyTopicsBase::TaxonomyTopicBase#taxo_link= RSS::Maker::TaxonomyTopicModel::TaxonomyTopicsBase::TaxonomyTopicBase#taxo_link RSS::Maker::TaxonomyTopicModel::TaxonomyTopicsBase::TaxonomyTopicBase#value= RSS::Maker::TaxonomyTopicModel::TaxonomyTopicsBase::TaxonomyTopicBase#value RSS::Maker::TaxonomyTopicModel::TaxonomyTopicsBase::TaxonomyTopicBase#have_required_values? RSS::Maker::TaxonomyTopicModel::TaxonomyTopicsBase::TaxonomyTopicBase#taxo_topics RSS::Maker::TextinputBase#description= RSS::Maker::TextinputBase#description RSS::Maker::TextinputBase#link= RSS::Maker::TextinputBase#link RSS::Maker::TextinputBase#name= RSS::Maker::TextinputBase#name RSS::Maker::TextinputBase#title= RSS::Maker::TextinputBase#title RSS::Maker::TrackBackModel::TrackBackAboutsBase::TrackBackAboutBase#content= RSS::Maker::TrackBackModel::TrackBackAboutsBase::TrackBackAboutBase#content RSS::Maker::TrackBackModel::TrackBackAboutsBase::TrackBackAboutBase#resource= RSS::Maker::TrackBackModel::TrackBackAboutsBase::TrackBackAboutBase#resource RSS::Maker::TrackBackModel::TrackBackAboutsBase::TrackBackAboutBase#value= RSS::Maker::TrackBackModel::TrackBackAboutsBase::TrackBackAboutBase#value RSS::Maker::TrackBackModel::TrackBackAboutsBase::TrackBackAboutBase#have_required_values? RSS::Maker::RSSBase#encoding=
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
x = RSS::Maker::RSS20::Items::Item::Title.new(maker)
p [:receiver, x.class]
p [:before, :content, field_value(x.content)]
v = "A & <B>"
x.content = v
p [:after, :content, field_value(x.content), x.content.equal?(v)]
p [:before, :type, field_value(x.type)]
v = "html"
x.type = v
p [:after, :type, field_value(x.type), x.type.equal?(v)]
p [:xhtml, field_value(x.xhtml)]
p [:xml_content, field_value(x.xml_content)]

maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20.new
p [:receiver, x.class]
p [:before, :encoding, field_value(x.encoding)]
v = "UTF-8"
x.encoding = v
p [:after, :encoding, field_value(x.encoding), x.encoding.equal?(v)]
p [:before, :standalone, field_value(x.standalone)]
v = false
x.standalone = v
p [:after, :standalone, field_value(x.standalone), x.standalone.equal?(v)]
p [:before, :taxo_topic, field_value(x.taxo_topic)]
v = "A & <B>"
x.taxo_topic = v
p [:after, :taxo_topic, field_value(x.taxo_topic), x.taxo_topic.equal?(v)]
p [:before, :version, field_value(x.version)]
v = "2.0"
x.version = v
p [:after, :version, field_value(x.version), x.version.equal?(v)]
p [:channel, field_value(x.channel)]
p [:feed_version, field_value(x.feed_version)]
p [:image, field_value(x.image)]
p [:items, field_value(x.items)]
p [:rss_version, field_value(x.rss_version)]
p [:taxo_topics, field_value(x.taxo_topics)]
p [:textinput, field_value(x.textinput)]
p [:xml_stylesheets, field_value(x.xml_stylesheets)]

maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::TaxonomyTopics::TaxonomyTopic.new(maker)
p [:receiver, x.class]
p [:before, :taxo_link, field_value(x.taxo_link)]
v = "https://example.invalid/x?a=1&b=2"
x.taxo_link = v
p [:after, :taxo_link, field_value(x.taxo_link), x.taxo_link.equal?(v)]
p [:before, :value, field_value(x.value)]
v = "A & <B>"
x.value = v
p [:after, :value, field_value(x.value), x.value.equal?(v)]
p [:have_required_values?, field_value(x.have_required_values?)]
p [:taxo_topics, field_value(x.taxo_topics)]

maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Textinput.new(maker)
p [:receiver, x.class]
p [:before, :description, field_value(x.description)]
v = "A & <B>"
x.description = v
p [:after, :description, field_value(x.description), x.description.equal?(v)]
p [:before, :link, field_value(x.link)]
v = "https://example.invalid/x?a=1&b=2"
x.link = v
p [:after, :link, field_value(x.link), x.link.equal?(v)]
p [:before, :name, field_value(x.name)]
v = "A & <B>"
x.name = v
p [:after, :name, field_value(x.name), x.name.equal?(v)]
p [:before, :title, field_value(x.title)]
v = "A & <B>"
x.title = v
p [:after, :title, field_value(x.title), x.title.equal?(v)]

maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Items::Item::TrackBackAbouts::TrackBackAbout.new(maker)
p [:receiver, x.class]
p [:before, :content, field_value(x.content)]
v = "A & <B>"
x.content = v
p [:after, :content, field_value(x.content), x.content.equal?(v)]
p [:before, :resource, field_value(x.resource)]
v = "https://example.invalid/x?a=1&b=2"
x.resource = v
p [:after, :resource, field_value(x.resource), x.resource.equal?(v)]
p [:before, :value, field_value(x.value)]
v = "A & <B>"
x.value = v
p [:after, :value, field_value(x.value), x.value.equal?(v)]
p [:have_required_values?, field_value(x.have_required_values?)]
