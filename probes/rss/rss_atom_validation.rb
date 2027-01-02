# targets: RSS::Atom::DateConstruct#atom_validate RSS::Atom::DuplicateLinkChecker#validate_duplicate_links RSS::Atom::Feed::Entry::Content#atom_validate RSS::Atom::TextConstruct#atom_validate RSS::Atom::TextConstruct#have_xml_content? RSS::Atom::TextConstruct#xhtml RSS::Atom::TextConstruct#xhtml= RSS::ImageModelUtils#validate_one_tag_name
require "rss"
t = RSS::Atom::Feed::Title.new
t.type = "xhtml"
p [:empty, t.have_xml_content?, t.xhtml]
[t, RSS::Atom::Feed::Updated.new, RSS::Atom::Feed::Entry::Content.new].each do |obj|
  begin
    p [:valid, obj.class, obj.atom_validate(false, [], RSS::Atom::URI)]
  rescue RSS::Error => e
    p [:error, obj.class, e.class]
  end
end
t.xhtml = RSS::XML::Element.new("div", nil, RSS::Atom::XHTML_URI, {}, ["ok"])
p [:now, t.xhtml.name, t.atom_validate(false, [], RSS::Atom::URI)]
l = RSS::Atom::Feed::Link.new
l.href = "urn:test"
begin
  RSS::Atom::Feed.new.validate_duplicate_links([l,l])
rescue RSS::Error => e
  p [:duplicate, e.class]
end
begin
  Object.new.extend(RSS::ImageModelUtils).validate_one_tag_name(false, "width", ["width","height"])
rescue RSS::Error => e
  p [:unknown, e.class]
end
