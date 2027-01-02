# targets: RSS::Atom::Feed::Entry::Summary#base= RSS::Atom::Feed::Entry::Summary#base RSS::Atom::Feed::Entry::Summary#content= RSS::Atom::Feed::Entry::Summary#content RSS::Atom::Feed::Entry::Summary#lang= RSS::Atom::Feed::Entry::Summary#lang RSS::Atom::Feed::Entry::Summary#type= RSS::Atom::Feed::Entry::Summary#type RSS::Atom::Feed::Entry::Summary#base_without_inherit RSS::Atom::Feed::Entry::Summary#lang_without_inherit RSS::Atom::Feed::Entry::Summary.need_parent? RSS::Atom::Feed::Entry::Summary.required_uri RSS::Atom::Feed::Entry::Summary.xml_getter RSS::Atom::Feed::Entry::Summary.xml_setter RSS::Atom::Feed::Generator#base= RSS::Atom::Feed::Generator#base RSS::Atom::Feed::Generator#content= RSS::Atom::Feed::Generator#content RSS::Atom::Feed::Generator#lang= RSS::Atom::Feed::Generator#lang RSS::Atom::Feed::Generator#uri= RSS::Atom::Feed::Generator#uri RSS::Atom::Feed::Generator#version= RSS::Atom::Feed::Generator#version RSS::Atom::Feed::Generator#base_without_inherit RSS::Atom::Feed::Generator#lang_without_inherit RSS::Atom::Feed::Generator#uri_without_base RSS::Atom::Feed::Generator.need_parent? RSS::Atom::Feed::Generator.required_uri RSS::Atom::Feed::Icon#base= RSS::Atom::Feed::Icon#base RSS::Atom::Feed::Icon#content= RSS::Atom::Feed::Icon#content RSS::Atom::Feed::Icon#lang= RSS::Atom::Feed::Icon#lang RSS::Atom::Feed::Icon#base_without_inherit RSS::Atom::Feed::Icon#content_without_base RSS::Atom::Feed::Icon#lang_without_inherit RSS::Atom::Feed::Icon.need_parent? RSS::Atom::Feed::Icon.required_uri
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
x = RSS::Atom::Feed::Entry::Summary.new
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
p [:need_parent?, RSS::Atom::Feed::Entry::Summary.need_parent?]
p [:required_uri, RSS::Atom::Feed::Entry::Summary.required_uri]
p [:xml_getter, RSS::Atom::Feed::Entry::Summary.xml_getter]
p [:xml_setter, RSS::Atom::Feed::Entry::Summary.xml_setter]

x = RSS::Atom::Feed::Generator.new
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
p [:before, :uri, field_value(x.uri)]
v = "https://example.invalid/x?a=1&b=2"
x.uri = v
p [:after, :uri, field_value(x.uri), x.uri.equal?(v)]
p [:before, :version, field_value(x.version)]
v = "2.0"
x.version = v
p [:after, :version, field_value(x.version), x.version.equal?(v)]
p [:base_without_inherit, field_value(x.base_without_inherit)]
p [:lang_without_inherit, field_value(x.lang_without_inherit)]
p [:uri_without_base, field_value(x.uri_without_base)]
p [:need_parent?, RSS::Atom::Feed::Generator.need_parent?]
p [:required_uri, RSS::Atom::Feed::Generator.required_uri]

x = RSS::Atom::Feed::Icon.new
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
p [:base_without_inherit, field_value(x.base_without_inherit)]
p [:content_without_base, field_value(x.content_without_base)]
p [:lang_without_inherit, field_value(x.lang_without_inherit)]
p [:need_parent?, RSS::Atom::Feed::Icon.need_parent?]
p [:required_uri, RSS::Atom::Feed::Icon.required_uri]
