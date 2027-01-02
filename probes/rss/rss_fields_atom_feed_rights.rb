# targets: RSS::Atom::Feed::Rights#base= RSS::Atom::Feed::Rights#base RSS::Atom::Feed::Rights#content= RSS::Atom::Feed::Rights#content RSS::Atom::Feed::Rights#lang= RSS::Atom::Feed::Rights#lang RSS::Atom::Feed::Rights#type= RSS::Atom::Feed::Rights#type RSS::Atom::Feed::Rights#base_without_inherit RSS::Atom::Feed::Rights#lang_without_inherit RSS::Atom::Feed::Rights.need_parent? RSS::Atom::Feed::Rights.required_uri RSS::Atom::Feed::Rights.xml_getter RSS::Atom::Feed::Rights.xml_setter RSS::Atom::Feed::Subtitle#base= RSS::Atom::Feed::Subtitle#base RSS::Atom::Feed::Subtitle#content= RSS::Atom::Feed::Subtitle#content RSS::Atom::Feed::Subtitle#lang= RSS::Atom::Feed::Subtitle#lang RSS::Atom::Feed::Subtitle#type= RSS::Atom::Feed::Subtitle#type RSS::Atom::Feed::Subtitle#base_without_inherit RSS::Atom::Feed::Subtitle#lang_without_inherit RSS::Atom::Feed::Subtitle.need_parent? RSS::Atom::Feed::Subtitle.required_uri RSS::Atom::Feed::Subtitle.xml_getter RSS::Atom::Feed::Subtitle.xml_setter RSS::Atom::Feed::Title#base= RSS::Atom::Feed::Title#base RSS::Atom::Feed::Title#content= RSS::Atom::Feed::Title#content RSS::Atom::Feed::Title#lang= RSS::Atom::Feed::Title#lang RSS::Atom::Feed::Title#type= RSS::Atom::Feed::Title#type RSS::Atom::Feed::Title#base_without_inherit RSS::Atom::Feed::Title#lang_without_inherit RSS::Atom::Feed::Title.need_parent? RSS::Atom::Feed::Title.required_uri RSS::Atom::Feed::Title.xml_getter RSS::Atom::Feed::Title.xml_setter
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
x = RSS::Atom::Feed::Rights.new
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
p [:before, :type, field_value(x.type)]
v = "html"
x.type = v
p [:after, :type, field_value(x.type), x.type.equal?(v)]
p [:base_without_inherit, field_value(x.base_without_inherit)]
p [:lang_without_inherit, field_value(x.lang_without_inherit)]
p [:need_parent?, RSS::Atom::Feed::Rights.need_parent?]
p [:required_uri, RSS::Atom::Feed::Rights.required_uri]
p [:xml_getter, RSS::Atom::Feed::Rights.xml_getter]
p [:xml_setter, RSS::Atom::Feed::Rights.xml_setter]

x = RSS::Atom::Feed::Subtitle.new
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
p [:before, :type, field_value(x.type)]
v = "html"
x.type = v
p [:after, :type, field_value(x.type), x.type.equal?(v)]
p [:base_without_inherit, field_value(x.base_without_inherit)]
p [:lang_without_inherit, field_value(x.lang_without_inherit)]
p [:need_parent?, RSS::Atom::Feed::Subtitle.need_parent?]
p [:required_uri, RSS::Atom::Feed::Subtitle.required_uri]
p [:xml_getter, RSS::Atom::Feed::Subtitle.xml_getter]
p [:xml_setter, RSS::Atom::Feed::Subtitle.xml_setter]

x = RSS::Atom::Feed::Title.new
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
p [:before, :type, field_value(x.type)]
v = "html"
x.type = v
p [:after, :type, field_value(x.type), x.type.equal?(v)]
p [:base_without_inherit, field_value(x.base_without_inherit)]
p [:lang_without_inherit, field_value(x.lang_without_inherit)]
p [:need_parent?, RSS::Atom::Feed::Title.need_parent?]
p [:required_uri, RSS::Atom::Feed::Title.required_uri]
p [:xml_getter, RSS::Atom::Feed::Title.xml_getter]
p [:xml_setter, RSS::Atom::Feed::Title.xml_setter]
