# targets: RSS::Maker::ItemsBase::ItemBase::SourceBase#content= RSS::Maker::ItemsBase::ItemBase::SourceBase#content RSS::Maker::ItemsBase::ItemBase::SourceBase#date= RSS::Maker::ItemsBase::ItemBase::SourceBase#date RSS::Maker::ItemsBase::ItemBase::SourceBase#id= RSS::Maker::ItemsBase::ItemBase::SourceBase#id RSS::Maker::ItemsBase::ItemBase::SourceBase#link= RSS::Maker::ItemsBase::ItemBase::SourceBase#link RSS::Maker::ItemsBase::ItemBase::SourceBase#updated= RSS::Maker::ItemsBase::ItemBase::SourceBase#updated RSS::Maker::ItemsBase::ItemBase::SourceBase#url= RSS::Maker::ItemsBase::ItemBase::SourceBase#url RSS::Maker::ItemsBase::ItemBase::SourceBase#authors RSS::Maker::ItemsBase::ItemBase::SourceBase#categories RSS::Maker::ItemsBase::ItemBase::SourceBase#contributors RSS::Maker::ItemsBase::ItemBase::SourceBase#generator RSS::Maker::ItemsBase::ItemBase::SourceBase#icon RSS::Maker::ItemsBase::ItemBase::SourceBase#links RSS::Maker::ItemsBase::ItemBase::SourceBase#logo RSS::Maker::ItemsBase::ItemBase::SourceBase#rights RSS::Maker::ItemsBase::ItemBase::SourceBase#subtitle RSS::Maker::ItemsBase::ItemBase::SourceBase#title RSS::Maker::ItemsBase::ItemBase::SourceBase::IconBase#url= RSS::Maker::ItemsBase::ItemBase::SourceBase::IconBase#url RSS::Maker::ItemsBase::ItemBase::SourceBase::LogoBase#uri= RSS::Maker::ItemsBase::ItemBase::SourceBase::LogoBase#uri RSS::Maker::ItemsBase::ItemBase::SourceBase::RightsBase#content= RSS::Maker::ItemsBase::ItemBase::SourceBase::RightsBase#content RSS::Maker::ItemsBase::ItemBase::SourceBase::RightsBase#type= RSS::Maker::ItemsBase::ItemBase::SourceBase::RightsBase#type RSS::Maker::ItemsBase::ItemBase::SourceBase::RightsBase#xhtml RSS::Maker::ItemsBase::ItemBase::SourceBase::RightsBase#xml_content RSS::Maker::ItemsBase::ItemBase::SourceBase::SubtitleBase#content= RSS::Maker::ItemsBase::ItemBase::SourceBase::SubtitleBase#content RSS::Maker::ItemsBase::ItemBase::SourceBase::SubtitleBase#type= RSS::Maker::ItemsBase::ItemBase::SourceBase::SubtitleBase#type RSS::Maker::ItemsBase::ItemBase::SourceBase::SubtitleBase#xhtml RSS::Maker::ItemsBase::ItemBase::SourceBase::SubtitleBase#xml_content RSS::Maker::ItemsBase::ItemBase::SourceBase::TitleBase#content= RSS::Maker::ItemsBase::ItemBase::SourceBase::TitleBase#content RSS::Maker::ItemsBase::ItemBase::SourceBase::TitleBase#type= RSS::Maker::ItemsBase::ItemBase::SourceBase::TitleBase#type RSS::Maker::ItemsBase::ItemBase::SourceBase::TitleBase#xhtml RSS::Maker::ItemsBase::ItemBase::SourceBase::TitleBase#xml_content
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
x = RSS::Maker::RSS20::Items::Item::Source.new(maker)
p [:receiver, x.class]
p [:before, :content, field_value(x.content)]
v = "A & <B>"
x.content = v
p [:after, :content, field_value(x.content), x.content.equal?(v)]
p [:before, :date, field_value(x.date)]
v = Time.utc(2024,2,29)
x.date = v
p [:after, :date, field_value(x.date), x.date.equal?(v)]
p [:before, :id, field_value(x.id)]
v = "https://example.invalid/x?a=1&b=2"
x.id = v
p [:after, :id, field_value(x.id), x.id.equal?(v)]
p [:before, :link, field_value(x.link)]
v = "https://example.invalid/x?a=1&b=2"
x.link = v
p [:after, :link, field_value(x.link), x.link.equal?(v)]
p [:before, :updated, field_value(x.updated)]
v = Time.utc(2024,2,29)
x.updated = v
p [:after, :updated, field_value(x.updated), x.updated.equal?(v)]
p [:before, :url, field_value(x.url)]
v = "https://example.invalid/x?a=1&b=2"
x.url = v
p [:after, :url, field_value(x.url), x.url.equal?(v)]
p [:authors, field_value(x.authors)]
p [:categories, field_value(x.categories)]
p [:contributors, field_value(x.contributors)]
p [:generator, field_value(x.generator)]
p [:icon, field_value(x.icon)]
p [:links, field_value(x.links)]
p [:logo, field_value(x.logo)]
p [:rights, field_value(x.rights)]
p [:subtitle, field_value(x.subtitle)]
p [:title, field_value(x.title)]

maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Items::Item::Source::Icon.new(maker)
p [:receiver, x.class]
p [:before, :url, field_value(x.url)]
v = "https://example.invalid/x?a=1&b=2"
x.url = v
p [:after, :url, field_value(x.url), x.url.equal?(v)]

maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Items::Item::Source::Logo.new(maker)
p [:receiver, x.class]
p [:before, :uri, field_value(x.uri)]
v = "https://example.invalid/x?a=1&b=2"
x.uri = v
p [:after, :uri, field_value(x.uri), x.uri.equal?(v)]

maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Items::Item::Source::Rights.new(maker)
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
x = RSS::Maker::RSS20::Items::Item::Source::Subtitle.new(maker)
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
x = RSS::Maker::RSS20::Items::Item::Source::Title.new(maker)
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
