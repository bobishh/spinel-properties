# targets: RSS::Rss::Channel::Cloud#domain= RSS::Rss::Channel::Cloud#domain RSS::Rss::Channel::Cloud#path= RSS::Rss::Channel::Cloud#path RSS::Rss::Channel::Cloud#port= RSS::Rss::Channel::Cloud#port RSS::Rss::Channel::Cloud#protocol= RSS::Rss::Channel::Cloud#protocol RSS::Rss::Channel::Cloud#registerProcedure= RSS::Rss::Channel::Cloud#registerProcedure RSS::Rss::Channel::Image#description= RSS::Rss::Channel::Image#description RSS::Rss::Channel::Image#height= RSS::Rss::Channel::Image#height RSS::Rss::Channel::Image#link= RSS::Rss::Channel::Image#link RSS::Rss::Channel::Image#title= RSS::Rss::Channel::Image#title RSS::Rss::Channel::Image#url= RSS::Rss::Channel::Image#url RSS::Rss::Channel::Image#width= RSS::Rss::Channel::Image#width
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
x = RSS::Rss::Channel::Cloud.new
p [:receiver, x.class]
p [:before, :domain, field_value(x.domain)]
v = "A & <B>"
x.domain = v
p [:after, :domain, field_value(x.domain), x.domain.equal?(v)]
p [:before, :path, field_value(x.path)]
v = "A & <B>"
x.path = v
p [:after, :path, field_value(x.path), x.path.equal?(v)]
p [:before, :port, field_value(x.port)]
v = 3
x.port = v
p [:after, :port, field_value(x.port), x.port.equal?(v)]
p [:before, :protocol, field_value(x.protocol)]
v = "A & <B>"
x.protocol = v
p [:after, :protocol, field_value(x.protocol), x.protocol.equal?(v)]
p [:before, :registerProcedure, field_value(x.registerProcedure)]
v = "A & <B>"
x.registerProcedure = v
p [:after, :registerProcedure, field_value(x.registerProcedure), x.registerProcedure.equal?(v)]

x = RSS::Rss::Channel::Image.new
p [:receiver, x.class]
p [:before, :description, field_value(x.description)]
v = "A & <B>"
x.description = v
p [:after, :description, field_value(x.description), x.description.equal?(v)]
p [:before, :height, field_value(x.height)]
v = 3
x.height = v
p [:after, :height, field_value(x.height), x.height.equal?(v)]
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
p [:before, :width, field_value(x.width)]
v = 3
x.width = v
p [:after, :width, field_value(x.width), x.width.equal?(v)]
