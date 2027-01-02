# targets: RSS::Maker::XMLStyleSheets::XMLStyleSheet#alternate= RSS::Maker::XMLStyleSheets::XMLStyleSheet#alternate RSS::Maker::XMLStyleSheets::XMLStyleSheet#charset= RSS::Maker::XMLStyleSheets::XMLStyleSheet#charset RSS::Maker::XMLStyleSheets::XMLStyleSheet#href= RSS::Maker::XMLStyleSheets::XMLStyleSheet#href RSS::Maker::XMLStyleSheets::XMLStyleSheet#media= RSS::Maker::XMLStyleSheets::XMLStyleSheet#media RSS::Maker::XMLStyleSheets::XMLStyleSheet#title= RSS::Maker::XMLStyleSheets::XMLStyleSheet#title RSS::Maker::XMLStyleSheets::XMLStyleSheet#type= RSS::Maker::XMLStyleSheets::XMLStyleSheet#type RSS::RDF#channel= RSS::RDF#channel RSS::RDF#image= RSS::RDF#image RSS::RDF#item= RSS::RDF#item RSS::RDF#set_item RSS::RDF#taxo_topic= RSS::RDF#taxo_topic RSS::RDF#set_taxo_topic RSS::RDF#textinput= RSS::RDF#textinput RSS::RDF#full_name RSS::RDF#items RSS::RDF#rss_version RSS::RDF#taxo_topics RSS::RDF.required_uri RSS::RDF::Bag#li= RSS::RDF::Bag#li RSS::RDF::Bag#set_li RSS::RDF::Bag#full_name RSS::RDF::Bag#lis RSS::RDF::Bag.required_uri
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
x = RSS::Maker::XMLStyleSheets::XMLStyleSheet.new(maker)
p [:receiver, x.class]
p [:before, :alternate, field_value(x.alternate)]
v = "yes"
x.alternate = v
p [:after, :alternate, field_value(x.alternate), x.alternate.equal?(v)]
p [:before, :charset, field_value(x.charset)]
v = "UTF-8"
x.charset = v
p [:after, :charset, field_value(x.charset), x.charset.equal?(v)]
p [:before, :href, field_value(x.href)]
v = "https://example.invalid/x?a=1&b=2"
x.href = v
p [:after, :href, field_value(x.href), x.href.equal?(v)]
p [:before, :media, field_value(x.media)]
v = "A & <B>"
x.media = v
p [:after, :media, field_value(x.media), x.media.equal?(v)]
p [:before, :title, field_value(x.title)]
v = "A & <B>"
x.title = v
p [:after, :title, field_value(x.title), x.title.equal?(v)]
p [:before, :type, field_value(x.type)]
v = "text/css"
x.type = v
p [:after, :type, field_value(x.type), x.type.equal?(v)]

x = RSS::RDF.new
p [:receiver, x.class]
p [:before, :channel, field_value(x.channel)]
v = RSS::RDF::Channel.new
x.channel = v
p [:after, :channel, field_value(x.channel), x.channel.equal?(v)]
p [:before, :image, field_value(x.image)]
v = RSS::RDF::Image.new
x.image = v
p [:after, :image, field_value(x.image), x.image.equal?(v)]
p [:before, :item, field_value(x.item)]
v = RSS::RDF::Item.new
x.item = v
p [:after, :item, field_value(x.item), x.item.equal?(v)]
x.set_item(RSS::RDF::Item.new)
p [:again, :item, field_value(x.item)]
p [:before, :taxo_topic, field_value(x.taxo_topic)]
v = RSS::TaxonomyTopicModel::TaxonomyTopic.new
x.taxo_topic = v
p [:after, :taxo_topic, field_value(x.taxo_topic), x.taxo_topic.equal?(v)]
x.set_taxo_topic(RSS::TaxonomyTopicModel::TaxonomyTopic.new)
p [:again, :taxo_topic, field_value(x.taxo_topic)]
p [:before, :textinput, field_value(x.textinput)]
v = RSS::RDF::Textinput.new
x.textinput = v
p [:after, :textinput, field_value(x.textinput), x.textinput.equal?(v)]
p [:full_name, field_value(x.full_name)]
p [:items, field_value(x.items)]
p [:rss_version, field_value(x.rss_version)]
p [:taxo_topics, field_value(x.taxo_topics)]
p [:required_uri, RSS::RDF.required_uri]

x = RSS::RDF::Bag.new
p [:receiver, x.class]
p [:before, :li, field_value(x.li)]
v = RSS::RDF::Li.new
x.li = v
p [:after, :li, field_value(x.li), x.li.equal?(v)]
x.set_li(RSS::RDF::Li.new)
p [:again, :li, field_value(x.li)]
p [:full_name, field_value(x.full_name)]
p [:lis, field_value(x.lis)]
p [:required_uri, RSS::RDF::Bag.required_uri]
