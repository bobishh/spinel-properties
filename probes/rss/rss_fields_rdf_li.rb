# targets: RSS::RDF::Li#resource= RSS::RDF::Li#resource RSS::RDF::Li#full_name RSS::RDF::Li.required_uri RSS::RDF::Seq#li= RSS::RDF::Seq#li RSS::RDF::Seq#set_li RSS::RDF::Seq#full_name RSS::RDF::Seq#lis RSS::RDF::Seq.required_uri RSS::RDF::Textinput#about= RSS::RDF::Textinput#about RSS::RDF::Textinput#date= RSS::RDF::Textinput#date RSS::RDF::Textinput#description= RSS::RDF::Textinput#description RSS::RDF::Textinput#link= RSS::RDF::Textinput#link RSS::RDF::Textinput#name= RSS::RDF::Textinput#name RSS::RDF::Textinput#title= RSS::RDF::Textinput#title RSS::RDF::Textinput.required_uri RSS::Rss#channel= RSS::Rss#channel RSS::Rss#feed_version= RSS::Rss#rss_version= RSS::Rss#rss_version RSS::Rss#image RSS::Rss#items RSS::Rss#textinput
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
x = RSS::RDF::Li.new
p [:receiver, x.class]
p [:before, :resource, field_value(x.resource)]
v = "https://example.invalid/x?a=1&b=2"
x.resource = v
p [:after, :resource, field_value(x.resource), x.resource.equal?(v)]
p [:full_name, field_value(x.full_name)]
p [:required_uri, RSS::RDF::Li.required_uri]

x = RSS::RDF::Seq.new
p [:receiver, x.class]
p [:before, :li, field_value(x.li)]
v = RSS::RDF::Li.new
x.li = v
p [:after, :li, field_value(x.li), x.li.equal?(v)]
x.set_li(RSS::RDF::Li.new)
p [:again, :li, field_value(x.li)]
p [:full_name, field_value(x.full_name)]
p [:lis, field_value(x.lis)]
p [:required_uri, RSS::RDF::Seq.required_uri]

x = RSS::RDF::Textinput.new
p [:receiver, x.class]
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
p [:required_uri, RSS::RDF::Textinput.required_uri]

x = RSS::Rss.new("2.0")
p [:receiver, x.class]
p [:before, :channel, field_value(x.channel)]
v = RSS::Rss::Channel.new
x.channel = v
p [:after, :channel, field_value(x.channel), x.channel.equal?(v)]
p [:before, :feed_version, field_value(x.feed_version)]
v = "2.0"
x.feed_version = v
p [:after, :feed_version, field_value(x.feed_version), x.feed_version.equal?(v)]
p [:before, :rss_version, field_value(x.rss_version)]
v = "2.0"
x.rss_version = v
p [:after, :rss_version, field_value(x.rss_version), x.rss_version.equal?(v)]
p [:image, field_value(x.image)]
p [:items, field_value(x.items)]
p [:textinput, field_value(x.textinput)]
