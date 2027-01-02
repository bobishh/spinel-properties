# targets: RSS::Atom::Feed::Updated#base= RSS::Atom::Feed::Updated#base RSS::Atom::Feed::Updated#content= RSS::Atom::Feed::Updated#content RSS::Atom::Feed::Updated#lang= RSS::Atom::Feed::Updated#lang RSS::Atom::Feed::Updated#base_without_inherit RSS::Atom::Feed::Updated#lang_without_inherit RSS::Atom::Feed::Updated.need_parent? RSS::Atom::Feed::Updated.required_uri RSS::Atom::PersonConstruct::Email#base= RSS::Atom::PersonConstruct::Email#base RSS::Atom::PersonConstruct::Email#content= RSS::Atom::PersonConstruct::Email#content RSS::Atom::PersonConstruct::Email#lang= RSS::Atom::PersonConstruct::Email#lang RSS::Atom::PersonConstruct::Email#base_without_inherit RSS::Atom::PersonConstruct::Email#lang_without_inherit RSS::Atom::PersonConstruct::Email.need_parent? RSS::Atom::PersonConstruct::Email.required_uri RSS::Atom::PersonConstruct::Name#base= RSS::Atom::PersonConstruct::Name#base RSS::Atom::PersonConstruct::Name#content= RSS::Atom::PersonConstruct::Name#content RSS::Atom::PersonConstruct::Name#lang= RSS::Atom::PersonConstruct::Name#lang RSS::Atom::PersonConstruct::Name#base_without_inherit RSS::Atom::PersonConstruct::Name#lang_without_inherit RSS::Atom::PersonConstruct::Name.need_parent? RSS::Atom::PersonConstruct::Name.required_uri RSS::Atom::PersonConstruct::Uri#base= RSS::Atom::PersonConstruct::Uri#base RSS::Atom::PersonConstruct::Uri#content= RSS::Atom::PersonConstruct::Uri#content RSS::Atom::PersonConstruct::Uri#lang= RSS::Atom::PersonConstruct::Uri#lang RSS::Atom::PersonConstruct::Uri#base_without_inherit RSS::Atom::PersonConstruct::Uri#content_without_base RSS::Atom::PersonConstruct::Uri#lang_without_inherit RSS::Atom::PersonConstruct::Uri.need_parent? RSS::Atom::PersonConstruct::Uri.required_uri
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
x = RSS::Atom::Feed::Updated.new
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
p [:need_parent?, RSS::Atom::Feed::Updated.need_parent?]
p [:required_uri, RSS::Atom::Feed::Updated.required_uri]

x = RSS::Atom::PersonConstruct::Email.new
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
p [:lang_without_inherit, field_value(x.lang_without_inherit)]
p [:need_parent?, RSS::Atom::PersonConstruct::Email.need_parent?]
p [:required_uri, RSS::Atom::PersonConstruct::Email.required_uri]

x = RSS::Atom::PersonConstruct::Name.new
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
p [:lang_without_inherit, field_value(x.lang_without_inherit)]
p [:need_parent?, RSS::Atom::PersonConstruct::Name.need_parent?]
p [:required_uri, RSS::Atom::PersonConstruct::Name.required_uri]

x = RSS::Atom::PersonConstruct::Uri.new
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
p [:need_parent?, RSS::Atom::PersonConstruct::Uri.need_parent?]
p [:required_uri, RSS::Atom::PersonConstruct::Uri.required_uri]
