# targets: RSS::RDF::Channel#_sy_updatePeriod= RSS::RDF::Channel#sy_updatePeriod RSS::RDF::Channel#about= RSS::RDF::Channel#about RSS::RDF::Channel#date= RSS::RDF::Channel#date RSS::RDF::Channel#description= RSS::RDF::Channel#description RSS::RDF::Channel#image= RSS::RDF::Channel#image RSS::RDF::Channel#image_favicon= RSS::RDF::Channel#image_favicon RSS::RDF::Channel#items= RSS::RDF::Channel#items RSS::RDF::Channel#link= RSS::RDF::Channel#link RSS::RDF::Channel#sy_updateBase= RSS::RDF::Channel#sy_updateBase RSS::RDF::Channel#sy_updateFrequency= RSS::RDF::Channel#sy_updateFrequency RSS::RDF::Channel#sy_updatePeriod= RSS::RDF::Channel#taxo_topics= RSS::RDF::Channel#taxo_topics RSS::RDF::Channel#textinput= RSS::RDF::Channel#textinput RSS::RDF::Channel#title= RSS::RDF::Channel#title RSS::RDF::Channel.required_uri RSS::RDF::Channel::Image#resource= RSS::RDF::Channel::Image#resource RSS::RDF::Channel::Image.required_uri RSS::RDF::Channel::Items#Seq= RSS::RDF::Channel::Items#Seq RSS::RDF::Channel::Items#resources RSS::RDF::Channel::Items.required_uri RSS::RDF::Channel::Textinput#resource= RSS::RDF::Channel::Textinput#resource RSS::RDF::Channel::Textinput.required_uri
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
x = RSS::RDF::Channel.new
p [:receiver, x.class]
p [:before, :_sy_updatePeriod, field_value(x.sy_updatePeriod)]
v = "daily"
x._sy_updatePeriod = v
p [:after, :_sy_updatePeriod, field_value(x.sy_updatePeriod), x.sy_updatePeriod.equal?(v)]
p [:before, :about, field_value(x.about)]
v = "https://example.invalid/x?a=1&b=2"
x.about = v
p [:after, :about, field_value(x.about), x.about.equal?(v)]
p [:before, :date, field_value(x.date)]
v = Time.utc(2024,2,29)
x.date = v
p [:after, :date, field_value(x.date), x.date.equal?(v)]
p [:before, :description, field_value(x.description)]
v = "A & <B>"
x.description = v
p [:after, :description, field_value(x.description), x.description.equal?(v)]
p [:before, :image, field_value(x.image)]
v = RSS::RDF::Channel::Image.new
x.image = v
p [:after, :image, field_value(x.image), x.image.equal?(v)]
p [:before, :image_favicon, field_value(x.image_favicon)]
v = RSS::ImageFaviconModel::ImageFavicon.new
x.image_favicon = v
p [:after, :image_favicon, field_value(x.image_favicon), x.image_favicon.equal?(v)]
p [:before, :items, field_value(x.items)]
v = RSS::RDF::Channel::Items.new
x.items = v
p [:after, :items, field_value(x.items), x.items.equal?(v)]
p [:before, :link, field_value(x.link)]
v = "https://example.invalid/x?a=1&b=2"
x.link = v
p [:after, :link, field_value(x.link), x.link.equal?(v)]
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
p [:before, :taxo_topics, field_value(x.taxo_topics)]
v = RSS::TaxonomyTopicsModel::TaxonomyTopics.new
x.taxo_topics = v
p [:after, :taxo_topics, field_value(x.taxo_topics), x.taxo_topics.equal?(v)]
p [:before, :textinput, field_value(x.textinput)]
v = RSS::RDF::Channel::Textinput.new
x.textinput = v
p [:after, :textinput, field_value(x.textinput), x.textinput.equal?(v)]
p [:before, :title, field_value(x.title)]
v = "A & <B>"
x.title = v
p [:after, :title, field_value(x.title), x.title.equal?(v)]
p [:required_uri, RSS::RDF::Channel.required_uri]

x = RSS::RDF::Channel::Image.new
p [:receiver, x.class]
p [:before, :resource, field_value(x.resource)]
v = "https://example.invalid/x?a=1&b=2"
x.resource = v
p [:after, :resource, field_value(x.resource), x.resource.equal?(v)]
p [:required_uri, RSS::RDF::Channel::Image.required_uri]

x = RSS::RDF::Channel::Items.new
p [:receiver, x.class]
p [:before, :Seq, field_value(x.Seq)]
v = RSS::RDF::Seq.new
x.Seq = v
p [:after, :Seq, field_value(x.Seq), x.Seq.equal?(v)]
p [:resources, field_value(x.resources)]
p [:required_uri, RSS::RDF::Channel::Items.required_uri]

x = RSS::RDF::Channel::Textinput.new
p [:receiver, x.class]
p [:before, :resource, field_value(x.resource)]
v = "https://example.invalid/x?a=1&b=2"
x.resource = v
p [:after, :resource, field_value(x.resource), x.resource.equal?(v)]
p [:required_uri, RSS::RDF::Channel::Textinput.required_uri]
