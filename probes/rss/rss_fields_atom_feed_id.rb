# targets: RSS::Atom::Feed::Id#base= RSS::Atom::Feed::Id#base RSS::Atom::Feed::Id#content= RSS::Atom::Feed::Id#content RSS::Atom::Feed::Id#lang= RSS::Atom::Feed::Id#lang RSS::Atom::Feed::Id#base_without_inherit RSS::Atom::Feed::Id#content_without_base RSS::Atom::Feed::Id#lang_without_inherit RSS::Atom::Feed::Id.need_parent? RSS::Atom::Feed::Id.required_uri RSS::Atom::Feed::Link#base= RSS::Atom::Feed::Link#base RSS::Atom::Feed::Link#href= RSS::Atom::Feed::Link#href RSS::Atom::Feed::Link#hreflang= RSS::Atom::Feed::Link#hreflang RSS::Atom::Feed::Link#lang= RSS::Atom::Feed::Link#lang RSS::Atom::Feed::Link#length= RSS::Atom::Feed::Link#length RSS::Atom::Feed::Link#rel= RSS::Atom::Feed::Link#rel RSS::Atom::Feed::Link#title= RSS::Atom::Feed::Link#title RSS::Atom::Feed::Link#type= RSS::Atom::Feed::Link#type RSS::Atom::Feed::Link#base_without_inherit RSS::Atom::Feed::Link#href_without_base RSS::Atom::Feed::Link#lang_without_inherit RSS::Atom::Feed::Link.need_parent? RSS::Atom::Feed::Link.required_uri RSS::Atom::Feed::Logo#base= RSS::Atom::Feed::Logo#base RSS::Atom::Feed::Logo#content= RSS::Atom::Feed::Logo#content RSS::Atom::Feed::Logo#lang= RSS::Atom::Feed::Logo#lang RSS::Atom::Feed::Logo#base_without_inherit RSS::Atom::Feed::Logo#content_without_base RSS::Atom::Feed::Logo#lang_without_inherit RSS::Atom::Feed::Logo.need_parent? RSS::Atom::Feed::Logo.required_uri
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
x = RSS::Atom::Feed::Id.new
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
p [:need_parent?, RSS::Atom::Feed::Id.need_parent?]
p [:required_uri, RSS::Atom::Feed::Id.required_uri]

x = RSS::Atom::Feed::Link.new
p [:receiver, x.class]
p [:before, :base, field_value(x.base)]
v = "https://example.invalid/x?a=1&b=2"
x.base = v
p [:after, :base, field_value(x.base), x.base.equal?(v)]
p [:before, :href, field_value(x.href)]
v = "https://example.invalid/x?a=1&b=2"
x.href = v
p [:after, :href, field_value(x.href), x.href.equal?(v)]
p [:before, :hreflang, field_value(x.hreflang)]
v = "en"
x.hreflang = v
p [:after, :hreflang, field_value(x.hreflang), x.hreflang.equal?(v)]
p [:before, :lang, field_value(x.lang)]
v = "en"
x.lang = v
p [:after, :lang, field_value(x.lang), x.lang.equal?(v)]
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
p [:base_without_inherit, field_value(x.base_without_inherit)]
p [:href_without_base, field_value(x.href_without_base)]
p [:lang_without_inherit, field_value(x.lang_without_inherit)]
p [:need_parent?, RSS::Atom::Feed::Link.need_parent?]
p [:required_uri, RSS::Atom::Feed::Link.required_uri]

x = RSS::Atom::Feed::Logo.new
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
p [:need_parent?, RSS::Atom::Feed::Logo.need_parent?]
p [:required_uri, RSS::Atom::Feed::Logo.required_uri]
