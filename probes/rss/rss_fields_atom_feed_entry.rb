# targets: RSS::Atom::Feed::Entry#author= RSS::Atom::Feed::Entry#author RSS::Atom::Feed::Entry#set_author RSS::Atom::Feed::Entry#base= RSS::Atom::Feed::Entry#base RSS::Atom::Feed::Entry#category= RSS::Atom::Feed::Entry#category RSS::Atom::Feed::Entry#set_category RSS::Atom::Feed::Entry#content= RSS::Atom::Feed::Entry#content RSS::Atom::Feed::Entry#contributor= RSS::Atom::Feed::Entry#contributor RSS::Atom::Feed::Entry#set_contributor RSS::Atom::Feed::Entry#date= RSS::Atom::Feed::Entry#date RSS::Atom::Feed::Entry#id= RSS::Atom::Feed::Entry#id RSS::Atom::Feed::Entry#lang= RSS::Atom::Feed::Entry#lang RSS::Atom::Feed::Entry#link= RSS::Atom::Feed::Entry#link RSS::Atom::Feed::Entry#set_link RSS::Atom::Feed::Entry#published= RSS::Atom::Feed::Entry#published RSS::Atom::Feed::Entry#rights= RSS::Atom::Feed::Entry#rights RSS::Atom::Feed::Entry#source= RSS::Atom::Feed::Entry#source RSS::Atom::Feed::Entry#summary= RSS::Atom::Feed::Entry#summary RSS::Atom::Feed::Entry#title= RSS::Atom::Feed::Entry#title RSS::Atom::Feed::Entry#updated= RSS::Atom::Feed::Entry#updated RSS::Atom::Feed::Entry#authors RSS::Atom::Feed::Entry#base_without_inherit RSS::Atom::Feed::Entry#categories RSS::Atom::Feed::Entry#contributors RSS::Atom::Feed::Entry#have_author? RSS::Atom::Feed::Entry#lang_without_inherit RSS::Atom::Feed::Entry#links RSS::Atom::Feed::Entry.need_parent? RSS::Atom::Feed::Entry.required_uri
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
x = RSS::Atom::Feed::Entry.new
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
p [:before, :content, field_value(x.content)]
v = RSS::Atom::Feed::Entry::Content.new
x.content = v
p [:after, :content, field_value(x.content), x.content.equal?(v)]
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
p [:before, :published, field_value(x.published)]
v = RSS::Atom::Feed::Entry::Published.new
x.published = v
p [:after, :published, field_value(x.published), x.published.equal?(v)]
p [:before, :rights, field_value(x.rights)]
v = RSS::Atom::Feed::Rights.new
x.rights = v
p [:after, :rights, field_value(x.rights), x.rights.equal?(v)]
p [:before, :source, field_value(x.source)]
v = RSS::Atom::Feed::Entry::Source.new
x.source = v
p [:after, :source, field_value(x.source), x.source.equal?(v)]
p [:before, :summary, field_value(x.summary)]
v = RSS::Atom::Feed::Entry::Summary.new
x.summary = v
p [:after, :summary, field_value(x.summary), x.summary.equal?(v)]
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
p [:need_parent?, RSS::Atom::Feed::Entry.need_parent?]
p [:required_uri, RSS::Atom::Feed::Entry.required_uri]
