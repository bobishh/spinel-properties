# targets: RSS::Maker::ItemsBase::ItemBase::ContentBase#content= RSS::Maker::ItemsBase::ItemBase::ContentBase#content RSS::Maker::ItemsBase::ItemBase::ContentBase#src= RSS::Maker::ItemsBase::ItemBase::ContentBase#src RSS::Maker::ItemsBase::ItemBase::ContentBase#type= RSS::Maker::ItemsBase::ItemBase::ContentBase#type RSS::Maker::ItemsBase::ItemBase::ContentBase#xml= RSS::Maker::ItemsBase::ItemBase::ContentBase#xml RSS::Maker::ItemsBase::ItemBase::ContentBase#xml_content= RSS::Maker::ItemsBase::ItemBase::ContentBase#xml_content RSS::Maker::ItemsBase::ItemBase::ContentBase#inline_html? RSS::Maker::ItemsBase::ItemBase::ContentBase#inline_other? RSS::Maker::ItemsBase::ItemBase::ContentBase#inline_other_base64? RSS::Maker::ItemsBase::ItemBase::ContentBase#inline_other_text? RSS::Maker::ItemsBase::ItemBase::ContentBase#inline_other_xml? RSS::Maker::ItemsBase::ItemBase::ContentBase#inline_text? RSS::Maker::ItemsBase::ItemBase::ContentBase#inline_xhtml? RSS::Maker::ItemsBase::ItemBase::ContentBase#out_of_line? RSS::Maker::ItemsBase::ItemBase::ContentBase#xhtml RSS::Maker::ItemsBase::ItemBase::DescriptionBase#content= RSS::Maker::ItemsBase::ItemBase::DescriptionBase#content RSS::Maker::ItemsBase::ItemBase::DescriptionBase#type= RSS::Maker::ItemsBase::ItemBase::DescriptionBase#type RSS::Maker::ItemsBase::ItemBase::DescriptionBase#xhtml RSS::Maker::ItemsBase::ItemBase::DescriptionBase#xml_content RSS::Maker::ItemsBase::ItemBase::EnclosureBase#length= RSS::Maker::ItemsBase::ItemBase::EnclosureBase#length RSS::Maker::ItemsBase::ItemBase::EnclosureBase#type= RSS::Maker::ItemsBase::ItemBase::EnclosureBase#type RSS::Maker::ItemsBase::ItemBase::EnclosureBase#url= RSS::Maker::ItemsBase::ItemBase::EnclosureBase#url RSS::Maker::ItemsBase::ItemBase::GuidBase#content= RSS::Maker::ItemsBase::ItemBase::GuidBase#content RSS::Maker::ItemsBase::ItemBase::GuidBase#isPermaLink= RSS::Maker::ItemsBase::ItemBase::GuidBase#isPermaLink RSS::Maker::ItemsBase::ItemBase::GuidBase#permanent_link= RSS::Maker::ItemsBase::ItemBase::GuidBase#permanent_link? RSS::Maker::ItemsBase::ItemBase::RightsBase#content= RSS::Maker::ItemsBase::ItemBase::RightsBase#content RSS::Maker::ItemsBase::ItemBase::RightsBase#type= RSS::Maker::ItemsBase::ItemBase::RightsBase#type RSS::Maker::ItemsBase::ItemBase::RightsBase#xhtml RSS::Maker::ItemsBase::ItemBase::RightsBase#xml_content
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
x = RSS::Maker::RSS20::Items::Item::Content.new(maker)
p [:receiver, x.class]
p [:before, :content, field_value(x.content)]
v = "A & <B>"
x.content = v
p [:after, :content, field_value(x.content), x.content.equal?(v)]
p [:before, :src, field_value(x.src)]
v = "https://example.invalid/x?a=1&b=2"
x.src = v
p [:after, :src, field_value(x.src), x.src.equal?(v)]
p [:before, :type, field_value(x.type)]
v = "html"
x.type = v
p [:after, :type, field_value(x.type), x.type.equal?(v)]
p [:before, :xml, field_value(x.xml)]
v = RSS::XML::Element.new("div", nil, "http://www.w3.org/1999/xhtml", {}, ["a&b"])
x.xml = v
p [:after, :xml, field_value(x.xml), x.xml.equal?(v)]
p [:before, :xml_content, field_value(x.xml_content)]
v = RSS::XML::Element.new("div", nil, "http://www.w3.org/1999/xhtml", {}, ["a&b"])
x.xml_content = v
p [:after, :xml_content, field_value(x.xml_content), x.xml_content.equal?(v)]
p [:inline_html?, field_value(x.inline_html?)]
p [:inline_other?, field_value(x.inline_other?)]
p [:inline_other_base64?, field_value(x.inline_other_base64?)]
p [:inline_other_text?, field_value(x.inline_other_text?)]
p [:inline_other_xml?, field_value(x.inline_other_xml?)]
p [:inline_text?, field_value(x.inline_text?)]
p [:inline_xhtml?, field_value(x.inline_xhtml?)]
p [:out_of_line?, field_value(x.out_of_line?)]
p [:xhtml, field_value(x.xhtml)]

maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Items::Item::Description.new(maker)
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
x = RSS::Maker::RSS20::Items::Item::Enclosure.new(maker)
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

maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Items::Item::Guid.new(maker)
p [:receiver, x.class]
p [:before, :content, field_value(x.content)]
v = "A & <B>"
x.content = v
p [:after, :content, field_value(x.content), x.content.equal?(v)]
p [:before, :isPermaLink, field_value(x.isPermaLink)]
v = false
x.isPermaLink = v
p [:after, :isPermaLink, field_value(x.isPermaLink), x.isPermaLink.equal?(v)]
p [:before, :permanent_link, field_value(x.permanent_link?)]
v = false
x.permanent_link = v
p [:after, :permanent_link, field_value(x.permanent_link?), x.permanent_link?.equal?(v)]

maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Items::Item::Rights.new(maker)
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
