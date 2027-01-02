# targets: RSS::Atom::Feed#author= RSS::Atom::Feed#author RSS::Atom::Feed#set_author RSS::Atom::Feed#base= RSS::Atom::Feed#base RSS::Atom::Feed#category= RSS::Atom::Feed#category RSS::Atom::Feed#set_category RSS::Atom::Feed#contributor= RSS::Atom::Feed#contributor RSS::Atom::Feed#set_contributor RSS::Atom::Feed#date= RSS::Atom::Feed#date RSS::Atom::Feed#entry= RSS::Atom::Feed#entry RSS::Atom::Feed#set_entry RSS::Atom::Feed#generator= RSS::Atom::Feed#generator RSS::Atom::Feed#icon= RSS::Atom::Feed#icon RSS::Atom::Feed#id= RSS::Atom::Feed#id RSS::Atom::Feed#lang= RSS::Atom::Feed#lang RSS::Atom::Feed#link= RSS::Atom::Feed#link RSS::Atom::Feed#set_link RSS::Atom::Feed#logo= RSS::Atom::Feed#logo RSS::Atom::Feed#rights= RSS::Atom::Feed#rights RSS::Atom::Feed#subtitle= RSS::Atom::Feed#subtitle RSS::Atom::Feed#title= RSS::Atom::Feed#title RSS::Atom::Feed#updated= RSS::Atom::Feed#updated RSS::Atom::Feed#authors RSS::Atom::Feed#base_without_inherit RSS::Atom::Feed#categories RSS::Atom::Feed#contributors RSS::Atom::Feed#entries RSS::Atom::Feed#have_author? RSS::Atom::Feed#items RSS::Atom::Feed#lang_without_inherit RSS::Atom::Feed#links RSS::Atom::Feed.need_parent? RSS::Atom::Feed.required_uri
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
x = RSS::Atom::Feed.new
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
p [:before, :date, field_value(x.date)]
v = Time.utc(2024,2,29)
x.date = v
p [:after, :date, field_value(x.date), x.date.equal?(v)]
p [:before, :entry, field_value(x.entry)]
v = RSS::Atom::Feed::Entry.new
x.entry = v
p [:after, :entry, field_value(x.entry), x.entry.equal?(v)]
x.set_entry(RSS::Atom::Feed::Entry.new)
p [:again, :entry, field_value(x.entry)]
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
p [:entries, field_value(x.entries)]
p [:have_author?, field_value(x.have_author?)]
p [:items, field_value(x.items)]
p [:lang_without_inherit, field_value(x.lang_without_inherit)]
p [:links, field_value(x.links)]
p [:need_parent?, RSS::Atom::Feed.need_parent?]
p [:required_uri, RSS::Atom::Feed.required_uri]
