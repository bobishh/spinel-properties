# targets: RSS::Atom::Feed::Entry::Content#base= RSS::Atom::Feed::Entry::Content#base RSS::Atom::Feed::Entry::Content#content= RSS::Atom::Feed::Entry::Content#content RSS::Atom::Feed::Entry::Content#lang= RSS::Atom::Feed::Entry::Content#lang RSS::Atom::Feed::Entry::Content#src= RSS::Atom::Feed::Entry::Content#src RSS::Atom::Feed::Entry::Content#type= RSS::Atom::Feed::Entry::Content#type RSS::Atom::Feed::Entry::Content#xml= RSS::Atom::Feed::Entry::Content#xml RSS::Atom::Feed::Entry::Content#base_without_inherit RSS::Atom::Feed::Entry::Content#have_xml_content? RSS::Atom::Feed::Entry::Content#inline_html? RSS::Atom::Feed::Entry::Content#inline_other? RSS::Atom::Feed::Entry::Content#inline_other_base64? RSS::Atom::Feed::Entry::Content#inline_other_text? RSS::Atom::Feed::Entry::Content#inline_other_xml? RSS::Atom::Feed::Entry::Content#inline_text? RSS::Atom::Feed::Entry::Content#inline_xhtml? RSS::Atom::Feed::Entry::Content#lang_without_inherit RSS::Atom::Feed::Entry::Content#mime_split RSS::Atom::Feed::Entry::Content#need_base64_encode? RSS::Atom::Feed::Entry::Content#out_of_line? RSS::Atom::Feed::Entry::Content#src_without_base RSS::Atom::Feed::Entry::Content#xhtml RSS::Atom::Feed::Entry::Content.need_parent? RSS::Atom::Feed::Entry::Content.required_uri RSS::Atom::Feed::Entry::Content.xml_getter RSS::Atom::Feed::Entry::Content.xml_setter RSS::Atom::Feed::Entry::Published#base= RSS::Atom::Feed::Entry::Published#base RSS::Atom::Feed::Entry::Published#content= RSS::Atom::Feed::Entry::Published#content RSS::Atom::Feed::Entry::Published#lang= RSS::Atom::Feed::Entry::Published#lang RSS::Atom::Feed::Entry::Published#base_without_inherit RSS::Atom::Feed::Entry::Published#lang_without_inherit RSS::Atom::Feed::Entry::Published.need_parent? RSS::Atom::Feed::Entry::Published.required_uri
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
x = RSS::Atom::Feed::Entry::Content.new
p [:receiver, x.class]
p [:before, :base, field_value(x.base)]
v = "https://example.invalid/x?a=1&b=2"
x.base = v
p [:after, :base, field_value(x.base), x.base.equal?(v)]
p [:before, :content, field_value(x.content)]
v = "A & <B>"
x.content = v
p [:after, :content, field_value(x.content), x.content.equal?(v)]
p [:before, :lang, field_value(x.lang)]
v = "en"
x.lang = v
p [:after, :lang, field_value(x.lang), x.lang.equal?(v)]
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
p [:base_without_inherit, field_value(x.base_without_inherit)]
p [:have_xml_content?, field_value(x.have_xml_content?)]
p [:inline_html?, field_value(x.inline_html?)]
p [:inline_other?, field_value(x.inline_other?)]
p [:inline_other_base64?, field_value(x.inline_other_base64?)]
p [:inline_other_text?, field_value(x.inline_other_text?)]
p [:inline_other_xml?, field_value(x.inline_other_xml?)]
p [:inline_text?, field_value(x.inline_text?)]
p [:inline_xhtml?, field_value(x.inline_xhtml?)]
p [:lang_without_inherit, field_value(x.lang_without_inherit)]
p [:mime_split, field_value(x.mime_split)]
p [:need_base64_encode?, field_value(x.need_base64_encode?)]
p [:out_of_line?, field_value(x.out_of_line?)]
p [:src_without_base, field_value(x.src_without_base)]
p [:xhtml, field_value(x.xhtml)]
p [:need_parent?, RSS::Atom::Feed::Entry::Content.need_parent?]
p [:required_uri, RSS::Atom::Feed::Entry::Content.required_uri]
p [:xml_getter, RSS::Atom::Feed::Entry::Content.xml_getter]
p [:xml_setter, RSS::Atom::Feed::Entry::Content.xml_setter]

x = RSS::Atom::Feed::Entry::Published.new
p [:receiver, x.class]
p [:before, :base, field_value(x.base)]
v = "https://example.invalid/x?a=1&b=2"
x.base = v
p [:after, :base, field_value(x.base), x.base.equal?(v)]
p [:before, :content, field_value(x.content)]
v = Time.utc(2024,2,29)
x.content = v
p [:after, :content, field_value(x.content), x.content.equal?(v)]
p [:before, :lang, field_value(x.lang)]
v = "en"
x.lang = v
p [:after, :lang, field_value(x.lang), x.lang.equal?(v)]
p [:base_without_inherit, field_value(x.base_without_inherit)]
p [:lang_without_inherit, field_value(x.lang_without_inherit)]
p [:need_parent?, RSS::Atom::Feed::Entry::Published.need_parent?]
p [:required_uri, RSS::Atom::Feed::Entry::Published.required_uri]
