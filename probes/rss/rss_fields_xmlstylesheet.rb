# targets: RSS::XMLStyleSheet#alternate= RSS::XMLStyleSheet#alternate RSS::XMLStyleSheet#charset= RSS::XMLStyleSheet#charset RSS::XMLStyleSheet#do_validate= RSS::XMLStyleSheet#do_validate RSS::XMLStyleSheet#href= RSS::XMLStyleSheet#href RSS::XMLStyleSheet#media= RSS::XMLStyleSheet#media RSS::XMLStyleSheet#title= RSS::XMLStyleSheet#title RSS::XMLStyleSheet#type= RSS::XMLStyleSheet#type RSS::XMLStyleSheet#to_s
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
x = RSS::XMLStyleSheet.new
p [:receiver, x.class]
p [:before, :alternate, field_value(x.alternate)]
v = "yes"
x.alternate = v
p [:after, :alternate, field_value(x.alternate), x.alternate.equal?(v)]
p [:before, :charset, field_value(x.charset)]
v = "UTF-8"
x.charset = v
p [:after, :charset, field_value(x.charset), x.charset.equal?(v)]
p [:before, :do_validate, field_value(x.do_validate)]
v = Time.utc(2024,2,29)
x.do_validate = v
p [:after, :do_validate, field_value(x.do_validate), x.do_validate.equal?(v)]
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
p [:xml, x.to_s]
