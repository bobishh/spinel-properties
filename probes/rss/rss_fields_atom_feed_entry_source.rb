# targets: RSS::Atom::Feed::Entry::Source#author= RSS::Atom::Feed::Entry::Source#author RSS::Atom::Feed::Entry::Source#set_author RSS::Atom::Feed::Entry::Source#base= RSS::Atom::Feed::Entry::Source#base RSS::Atom::Feed::Entry::Source#category= RSS::Atom::Feed::Entry::Source#category RSS::Atom::Feed::Entry::Source#set_category RSS::Atom::Feed::Entry::Source#contributor= RSS::Atom::Feed::Entry::Source#contributor RSS::Atom::Feed::Entry::Source#set_contributor RSS::Atom::Feed::Entry::Source#generator= RSS::Atom::Feed::Entry::Source#generator RSS::Atom::Feed::Entry::Source#icon= RSS::Atom::Feed::Entry::Source#icon RSS::Atom::Feed::Entry::Source#id= RSS::Atom::Feed::Entry::Source#id RSS::Atom::Feed::Entry::Source#lang= RSS::Atom::Feed::Entry::Source#lang RSS::Atom::Feed::Entry::Source#link= RSS::Atom::Feed::Entry::Source#link RSS::Atom::Feed::Entry::Source#set_link RSS::Atom::Feed::Entry::Source#logo= RSS::Atom::Feed::Entry::Source#logo RSS::Atom::Feed::Entry::Source#rights= RSS::Atom::Feed::Entry::Source#rights RSS::Atom::Feed::Entry::Source#subtitle= RSS::Atom::Feed::Entry::Source#subtitle RSS::Atom::Feed::Entry::Source#title= RSS::Atom::Feed::Entry::Source#title RSS::Atom::Feed::Entry::Source#updated= RSS::Atom::Feed::Entry::Source#updated RSS::Atom::Feed::Entry::Source#authors RSS::Atom::Feed::Entry::Source#base_without_inherit RSS::Atom::Feed::Entry::Source#categories RSS::Atom::Feed::Entry::Source#contributors RSS::Atom::Feed::Entry::Source#have_author? RSS::Atom::Feed::Entry::Source#lang_without_inherit RSS::Atom::Feed::Entry::Source#links RSS::Atom::Feed::Entry::Source.need_parent? RSS::Atom::Feed::Entry::Source.required_uri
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
x = RSS::Atom::Feed::Entry::Source.new
p [:receiver, x.class]
p [:before, :author, field_value(x.author)]
v = RSS::Atom::Feed::Author.new
x.author = v
p [:after, :author, field_value(x.author), x.author.equal?(v)]
x.set_author(RSS::Atom::Feed::Author.new)
p [:again, :author, field_value(x.author)]
p [:before, :base, field_value(x.base)]
v = "https://example.invalid/x?a=1&b=2"
x.base = v
p [:after, :base, field_value(x.base), x.base.equal?(v)]
p [:before, :category, field_value(x.category)]
v = RSS::Atom::Feed::Category.new
x.category = v
p [:after, :category, field_value(x.category), x.category.equal?(v)]
x.set_category(RSS::Atom::Feed::Category.new)
p [:again, :category, field_value(x.category)]
p [:before, :contributor, field_value(x.contributor)]
v = RSS::Atom::Feed::Contributor.new
x.contributor = v
p [:after, :contributor, field_value(x.contributor), x.contributor.equal?(v)]
x.set_contributor(RSS::Atom::Feed::Contributor.new)
p [:again, :contributor, field_value(x.contributor)]
p [:before, :generator, field_value(x.generator)]
v = RSS::Atom::Feed::Generator.new
x.generator = v
p [:after, :generator, field_value(x.generator), x.generator.equal?(v)]
p [:before, :icon, field_value(x.icon)]
v = RSS::Atom::Feed::Icon.new
x.icon = v
p [:after, :icon, field_value(x.icon), x.icon.equal?(v)]
p [:before, :id, field_value(x.id)]
v = RSS::Atom::Feed::Id.new
x.id = v
p [:after, :id, field_value(x.id), x.id.equal?(v)]
p [:before, :lang, field_value(x.lang)]
v = "en"
x.lang = v
p [:after, :lang, field_value(x.lang), x.lang.equal?(v)]
p [:before, :link, field_value(x.link)]
v = RSS::Atom::Feed::Link.new
x.link = v
p [:after, :link, field_value(x.link), x.link.equal?(v)]
x.set_link(RSS::Atom::Feed::Link.new)
p [:again, :link, field_value(x.link)]
p [:before, :logo, field_value(x.logo)]
v = RSS::Atom::Feed::Logo.new
x.logo = v
p [:after, :logo, field_value(x.logo), x.logo.equal?(v)]
p [:before, :rights, field_value(x.rights)]
v = RSS::Atom::Feed::Rights.new
x.rights = v
p [:after, :rights, field_value(x.rights), x.rights.equal?(v)]
p [:before, :subtitle, field_value(x.subtitle)]
v = RSS::Atom::Feed::Subtitle.new
x.subtitle = v
p [:after, :subtitle, field_value(x.subtitle), x.subtitle.equal?(v)]
p [:before, :title, field_value(x.title)]
v = RSS::Atom::Feed::Title.new
x.title = v
p [:after, :title, field_value(x.title), x.title.equal?(v)]
p [:before, :updated, field_value(x.updated)]
v = RSS::Atom::Feed::Updated.new
x.updated = v
p [:after, :updated, field_value(x.updated), x.updated.equal?(v)]
p [:authors, field_value(x.authors)]
p [:base_without_inherit, field_value(x.base_without_inherit)]
p [:categories, field_value(x.categories)]
p [:contributors, field_value(x.contributors)]
p [:have_author?, field_value(x.have_author?)]
p [:lang_without_inherit, field_value(x.lang_without_inherit)]
p [:links, field_value(x.links)]
p [:need_parent?, RSS::Atom::Feed::Entry::Source.need_parent?]
p [:required_uri, RSS::Atom::Feed::Entry::Source.required_uri]
