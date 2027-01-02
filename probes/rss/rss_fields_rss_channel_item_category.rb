# targets: RSS::Rss::Channel::Item::Category#content= RSS::Rss::Channel::Item::Category#content RSS::Rss::Channel::Item::Category#domain= RSS::Rss::Channel::Item::Category#domain RSS::Rss::Channel::Item::Enclosure#length= RSS::Rss::Channel::Item::Enclosure#length RSS::Rss::Channel::Item::Enclosure#type= RSS::Rss::Channel::Item::Enclosure#type RSS::Rss::Channel::Item::Enclosure#url= RSS::Rss::Channel::Item::Enclosure#url RSS::Rss::Channel::Item::Guid#content= RSS::Rss::Channel::Item::Guid#content RSS::Rss::Channel::Item::Guid#isPermaLink= RSS::Rss::Channel::Item::Guid#isPermaLink RSS::Rss::Channel::Item::Guid#PermaLink? RSS::Rss::Channel::Item::Source#content= RSS::Rss::Channel::Item::Source#content RSS::Rss::Channel::Item::Source#url= RSS::Rss::Channel::Item::Source#url RSS::Rss::Channel::SkipDays#day= RSS::Rss::Channel::SkipDays#day RSS::Rss::Channel::SkipDays#set_day RSS::Rss::Channel::SkipDays#days RSS::Rss::Channel::SkipDays::Day#content= RSS::Rss::Channel::SkipDays::Day#content RSS::Rss::Channel::SkipHours#hour= RSS::Rss::Channel::SkipHours#hour RSS::Rss::Channel::SkipHours#set_hour RSS::Rss::Channel::SkipHours#hours RSS::Rss::Channel::SkipHours::Hour#content= RSS::Rss::Channel::SkipHours::Hour#content RSS::Rss::Channel::TextInput#description= RSS::Rss::Channel::TextInput#description RSS::Rss::Channel::TextInput#link= RSS::Rss::Channel::TextInput#link RSS::Rss::Channel::TextInput#name= RSS::Rss::Channel::TextInput#name RSS::Rss::Channel::TextInput#title= RSS::Rss::Channel::TextInput#title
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
x = RSS::Rss::Channel::Item::Category.new
p [:receiver, x.class]
p [:before, :content, field_value(x.content)]
v = "A & <B>"
x.content = v
p [:after, :content, field_value(x.content), x.content.equal?(v)]
p [:before, :domain, field_value(x.domain)]
v = "A & <B>"
x.domain = v
p [:after, :domain, field_value(x.domain), x.domain.equal?(v)]

x = RSS::Rss::Channel::Item::Enclosure.new
p [:receiver, x.class]
p [:before, :length, field_value(x.length)]
v = 3
x.length = v
p [:after, :length, field_value(x.length), x.length.equal?(v)]
p [:before, :type, field_value(x.type)]
v = "html"
x.type = v
p [:after, :type, field_value(x.type), x.type.equal?(v)]
p [:before, :url, field_value(x.url)]
v = "https://example.invalid/x?a=1&b=2"
x.url = v
p [:after, :url, field_value(x.url), x.url.equal?(v)]

x = RSS::Rss::Channel::Item::Guid.new
p [:receiver, x.class]
p [:before, :content, field_value(x.content)]
v = "A & <B>"
x.content = v
p [:after, :content, field_value(x.content), x.content.equal?(v)]
p [:before, :isPermaLink, field_value(x.isPermaLink)]
v = false
x.isPermaLink = v
p [:after, :isPermaLink, field_value(x.isPermaLink), x.isPermaLink.equal?(v)]
p [:PermaLink?, field_value(x.PermaLink?)]

x = RSS::Rss::Channel::Item::Source.new
p [:receiver, x.class]
p [:before, :content, field_value(x.content)]
v = "A & <B>"
x.content = v
p [:after, :content, field_value(x.content), x.content.equal?(v)]
p [:before, :url, field_value(x.url)]
v = "https://example.invalid/x?a=1&b=2"
x.url = v
p [:after, :url, field_value(x.url), x.url.equal?(v)]

x = RSS::Rss::Channel::SkipDays.new
p [:receiver, x.class]
p [:before, :day, field_value(x.day)]
v = RSS::Rss::Channel::SkipDays::Day.new
x.day = v
p [:after, :day, field_value(x.day), x.day.equal?(v)]
x.set_day(RSS::Rss::Channel::SkipDays::Day.new)
p [:again, :day, field_value(x.day)]
p [:days, field_value(x.days)]

x = RSS::Rss::Channel::SkipDays::Day.new
p [:receiver, x.class]
p [:before, :content, field_value(x.content)]
v = "Monday"
x.content = v
p [:after, :content, field_value(x.content), x.content.equal?(v)]

x = RSS::Rss::Channel::SkipHours.new
p [:receiver, x.class]
p [:before, :hour, field_value(x.hour)]
v = RSS::Rss::Channel::SkipHours::Hour.new
x.hour = v
p [:after, :hour, field_value(x.hour), x.hour.equal?(v)]
x.set_hour(RSS::Rss::Channel::SkipHours::Hour.new)
p [:again, :hour, field_value(x.hour)]
p [:hours, field_value(x.hours)]

x = RSS::Rss::Channel::SkipHours::Hour.new
p [:receiver, x.class]
p [:before, :content, field_value(x.content)]
v = 3
x.content = v
p [:after, :content, field_value(x.content), x.content.equal?(v)]

x = RSS::Rss::Channel::TextInput.new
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
