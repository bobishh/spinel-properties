# targets: RSS::Atom::Feed::Author#base= RSS::Atom::Feed::Author#base RSS::Atom::Feed::Author#email= RSS::Atom::Feed::Author#email RSS::Atom::Feed::Author#lang= RSS::Atom::Feed::Author#lang RSS::Atom::Feed::Author#name= RSS::Atom::Feed::Author#name RSS::Atom::Feed::Author#uri= RSS::Atom::Feed::Author#uri RSS::Atom::Feed::Author#base_without_inherit RSS::Atom::Feed::Author#lang_without_inherit RSS::Atom::Feed::Author.need_parent? RSS::Atom::Feed::Author.required_uri RSS::Atom::Feed::Category#base= RSS::Atom::Feed::Category#base RSS::Atom::Feed::Category#label= RSS::Atom::Feed::Category#label RSS::Atom::Feed::Category#lang= RSS::Atom::Feed::Category#lang RSS::Atom::Feed::Category#scheme= RSS::Atom::Feed::Category#scheme RSS::Atom::Feed::Category#term= RSS::Atom::Feed::Category#term RSS::Atom::Feed::Category#base_without_inherit RSS::Atom::Feed::Category#lang_without_inherit RSS::Atom::Feed::Category#scheme_without_base RSS::Atom::Feed::Category.need_parent? RSS::Atom::Feed::Category.required_uri RSS::Atom::Feed::Contributor#base= RSS::Atom::Feed::Contributor#base RSS::Atom::Feed::Contributor#email= RSS::Atom::Feed::Contributor#email RSS::Atom::Feed::Contributor#lang= RSS::Atom::Feed::Contributor#lang RSS::Atom::Feed::Contributor#name= RSS::Atom::Feed::Contributor#name RSS::Atom::Feed::Contributor#uri= RSS::Atom::Feed::Contributor#uri RSS::Atom::Feed::Contributor#base_without_inherit RSS::Atom::Feed::Contributor#lang_without_inherit RSS::Atom::Feed::Contributor.need_parent? RSS::Atom::Feed::Contributor.required_uri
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
x = RSS::Atom::Feed::Author.new
p [:receiver, x.class]
p [:before, :base, field_value(x.base)]
v = "https://example.invalid/x?a=1&b=2"
x.base = v
p [:after, :base, field_value(x.base), x.base.equal?(v)]
p [:before, :email, field_value(x.email)]
v = RSS::Atom::PersonConstruct::Email.new
x.email = v
p [:after, :email, field_value(x.email), x.email.equal?(v)]
p [:before, :lang, field_value(x.lang)]
v = "en"
x.lang = v
p [:after, :lang, field_value(x.lang), x.lang.equal?(v)]
p [:before, :name, field_value(x.name)]
v = RSS::Atom::PersonConstruct::Name.new
x.name = v
p [:after, :name, field_value(x.name), x.name.equal?(v)]
p [:before, :uri, field_value(x.uri)]
v = RSS::Atom::PersonConstruct::Uri.new
x.uri = v
p [:after, :uri, field_value(x.uri), x.uri.equal?(v)]
p [:base_without_inherit, field_value(x.base_without_inherit)]
p [:lang_without_inherit, field_value(x.lang_without_inherit)]
p [:need_parent?, RSS::Atom::Feed::Author.need_parent?]
p [:required_uri, RSS::Atom::Feed::Author.required_uri]

x = RSS::Atom::Feed::Category.new
p [:receiver, x.class]
p [:before, :base, field_value(x.base)]
v = "https://example.invalid/x?a=1&b=2"
x.base = v
p [:after, :base, field_value(x.base), x.base.equal?(v)]
p [:before, :label, field_value(x.label)]
v = "A & <B>"
x.label = v
p [:after, :label, field_value(x.label), x.label.equal?(v)]
p [:before, :lang, field_value(x.lang)]
v = "en"
x.lang = v
p [:after, :lang, field_value(x.lang), x.lang.equal?(v)]
p [:before, :scheme, field_value(x.scheme)]
v = "https://example.invalid/x?a=1&b=2"
x.scheme = v
p [:after, :scheme, field_value(x.scheme), x.scheme.equal?(v)]
p [:before, :term, field_value(x.term)]
v = "A & <B>"
x.term = v
p [:after, :term, field_value(x.term), x.term.equal?(v)]
p [:base_without_inherit, field_value(x.base_without_inherit)]
p [:lang_without_inherit, field_value(x.lang_without_inherit)]
p [:scheme_without_base, field_value(x.scheme_without_base)]
p [:need_parent?, RSS::Atom::Feed::Category.need_parent?]
p [:required_uri, RSS::Atom::Feed::Category.required_uri]

x = RSS::Atom::Feed::Contributor.new
p [:receiver, x.class]
p [:before, :base, field_value(x.base)]
v = "https://example.invalid/x?a=1&b=2"
x.base = v
p [:after, :base, field_value(x.base), x.base.equal?(v)]
p [:before, :email, field_value(x.email)]
v = RSS::Atom::PersonConstruct::Email.new
x.email = v
p [:after, :email, field_value(x.email), x.email.equal?(v)]
p [:before, :lang, field_value(x.lang)]
v = "en"
x.lang = v
p [:after, :lang, field_value(x.lang), x.lang.equal?(v)]
p [:before, :name, field_value(x.name)]
v = RSS::Atom::PersonConstruct::Name.new
x.name = v
p [:after, :name, field_value(x.name), x.name.equal?(v)]
p [:before, :uri, field_value(x.uri)]
v = RSS::Atom::PersonConstruct::Uri.new
x.uri = v
p [:after, :uri, field_value(x.uri), x.uri.equal?(v)]
p [:base_without_inherit, field_value(x.base_without_inherit)]
p [:lang_without_inherit, field_value(x.lang_without_inherit)]
p [:need_parent?, RSS::Atom::Feed::Contributor.need_parent?]
p [:required_uri, RSS::Atom::Feed::Contributor.required_uri]
