# targets: RSS::Maker::ChannelBase::GeneratorBase#content= RSS::Maker::ChannelBase::GeneratorBase#content RSS::Maker::ChannelBase::GeneratorBase#uri= RSS::Maker::ChannelBase::GeneratorBase#uri RSS::Maker::ChannelBase::GeneratorBase#version= RSS::Maker::ChannelBase::GeneratorBase#version RSS::Maker::ChannelBase::LinksBase::LinkBase#href= RSS::Maker::ChannelBase::LinksBase::LinkBase#href RSS::Maker::ChannelBase::LinksBase::LinkBase#hreflang= RSS::Maker::ChannelBase::LinksBase::LinkBase#hreflang RSS::Maker::ChannelBase::LinksBase::LinkBase#length= RSS::Maker::ChannelBase::LinksBase::LinkBase#length RSS::Maker::ChannelBase::LinksBase::LinkBase#rel= RSS::Maker::ChannelBase::LinksBase::LinkBase#rel RSS::Maker::ChannelBase::LinksBase::LinkBase#title= RSS::Maker::ChannelBase::LinksBase::LinkBase#title RSS::Maker::ChannelBase::LinksBase::LinkBase#type= RSS::Maker::ChannelBase::LinksBase::LinkBase#type RSS::Maker::ChannelBase::SkipDaysBase::DayBase#content= RSS::Maker::ChannelBase::SkipDaysBase::DayBase#content RSS::Maker::ChannelBase::SkipHoursBase::HourBase#content= RSS::Maker::ChannelBase::SkipHoursBase::HourBase#content RSS::Maker::ChannelBase::TitleBase#content= RSS::Maker::ChannelBase::TitleBase#content RSS::Maker::ChannelBase::TitleBase#type= RSS::Maker::ChannelBase::TitleBase#type RSS::Maker::ChannelBase::TitleBase#xhtml RSS::Maker::ChannelBase::TitleBase#xml_content RSS::Maker::ITunesChannelModel::ITunesImageBase#href= RSS::Maker::ITunesChannelModel::ITunesImageBase#href RSS::Maker::ITunesChannelModel::ITunesOwnerBase#itunes_email= RSS::Maker::ITunesChannelModel::ITunesOwnerBase#itunes_email RSS::Maker::ITunesChannelModel::ITunesOwnerBase#itunes_name= RSS::Maker::ITunesChannelModel::ITunesOwnerBase#itunes_name RSS::Maker::ITunesItemModel::ITunesDurationBase#content= RSS::Maker::ITunesItemModel::ITunesDurationBase#content RSS::Maker::ITunesItemModel::ITunesDurationBase#hour= RSS::Maker::ITunesItemModel::ITunesDurationBase#hour RSS::Maker::ITunesItemModel::ITunesDurationBase#minute= RSS::Maker::ITunesItemModel::ITunesDurationBase#minute RSS::Maker::ITunesItemModel::ITunesDurationBase#second= RSS::Maker::ITunesItemModel::ITunesDurationBase#second RSS::Maker::ITunesItemModel::ITunesImageBase#href= RSS::Maker::ITunesItemModel::ITunesImageBase#href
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
x = RSS::Maker::RSS20::Channel::Generator.new(maker)
p [:receiver, x.class]
p [:before, :content, field_value(x.content)]
v = "A & <B>"
x.content = v
p [:after, :content, field_value(x.content), x.content.equal?(v)]
p [:before, :uri, field_value(x.uri)]
v = "https://example.invalid/x?a=1&b=2"
x.uri = v
p [:after, :uri, field_value(x.uri), x.uri.equal?(v)]
p [:before, :version, field_value(x.version)]
v = "2.0"
x.version = v
p [:after, :version, field_value(x.version), x.version.equal?(v)]

maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Channel::Links::Link.new(maker)
p [:receiver, x.class]
p [:before, :href, field_value(x.href)]
v = "https://example.invalid/x?a=1&b=2"
x.href = v
p [:after, :href, field_value(x.href), x.href.equal?(v)]
p [:before, :hreflang, field_value(x.hreflang)]
v = "en"
x.hreflang = v
p [:after, :hreflang, field_value(x.hreflang), x.hreflang.equal?(v)]
p [:before, :length, field_value(x.length)]
v = 3
x.length = v
p [:after, :length, field_value(x.length), x.length.equal?(v)]
p [:before, :rel, field_value(x.rel)]
v = "A & <B>"
x.rel = v
p [:after, :rel, field_value(x.rel), x.rel.equal?(v)]
p [:before, :title, field_value(x.title)]
v = "A & <B>"
x.title = v
p [:after, :title, field_value(x.title), x.title.equal?(v)]
p [:before, :type, field_value(x.type)]
v = "html"
x.type = v
p [:after, :type, field_value(x.type), x.type.equal?(v)]

maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Channel::SkipDays::Day.new(maker)
p [:receiver, x.class]
p [:before, :content, field_value(x.content)]
v = "A & <B>"
x.content = v
p [:after, :content, field_value(x.content), x.content.equal?(v)]

maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Channel::SkipHours::Hour.new(maker)
p [:receiver, x.class]
p [:before, :content, field_value(x.content)]
v = "A & <B>"
x.content = v
p [:after, :content, field_value(x.content), x.content.equal?(v)]

maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Channel::Title.new(maker)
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
x = RSS::Maker::ChannelBase::ITunesImage.new(maker)
p [:receiver, x.class]
p [:before, :href, field_value(x.href)]
v = "https://example.invalid/x?a=1&b=2"
x.href = v
p [:after, :href, field_value(x.href), x.href.equal?(v)]

maker = RSS::Maker::RSS20.new
x = RSS::Maker::ChannelBase::ITunesOwner.new(maker)
p [:receiver, x.class]
p [:before, :itunes_email, field_value(x.itunes_email)]
v = "A & <B>"
x.itunes_email = v
p [:after, :itunes_email, field_value(x.itunes_email), x.itunes_email.equal?(v)]
p [:before, :itunes_name, field_value(x.itunes_name)]
v = "A & <B>"
x.itunes_name = v
p [:after, :itunes_name, field_value(x.itunes_name), x.itunes_name.equal?(v)]

maker = RSS::Maker::RSS20.new
x = RSS::Maker::ItemsBase::ItemBase::ITunesDuration.new(maker)
p [:receiver, x.class]
p [:before, :content, field_value(x.content)]
v = "03:02"
x.content = v
p [:after, :content, field_value(x.content), x.content.equal?(v)]
p [:before, :hour, field_value(x.hour)]
v = 3
x.hour = v
p [:after, :hour, field_value(x.hour), x.hour.equal?(v)]
p [:before, :minute, field_value(x.minute)]
v = 3
x.minute = v
p [:after, :minute, field_value(x.minute), x.minute.equal?(v)]
p [:before, :second, field_value(x.second)]
v = 3
x.second = v
p [:after, :second, field_value(x.second), x.second.equal?(v)]

maker = RSS::Maker::RSS20.new
x = RSS::Maker::ItemsBase::ItemBase::ITunesImage.new(maker)
p [:receiver, x.class]
p [:before, :href, field_value(x.href)]
v = "https://example.invalid/x?a=1&b=2"
x.href = v
p [:after, :href, field_value(x.href), x.href.equal?(v)]
