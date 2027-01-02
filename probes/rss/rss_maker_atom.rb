# targets: RSS::Maker::AtomPersons.def_atom_persons RSS::Maker::AtomTextConstruct.def_atom_text_construct RSS::Maker::AtomTextConstructBase::EnsureXMLContent#ensure_xml_content RSS::Maker::AtomTextConstructBase::EnsureXMLContent#xhtml= RSS::Maker::AtomTextConstructBase::EnsureXMLContent#xml_content= RSS::Maker::AtomTextConstructBase::EnsureXMLContent.included
require "rss"
class AtomLabel < RSS::Maker::Base; end
wrap = RSS::Maker::AtomTextConstructBase::EnsureXMLContent
AtomLabel.include(wrap)
class SecondLabel < RSS::Maker::Base; end
wrap.included(SecondLabel)
p [:included, SecondLabel.method_defined?(:xhtml)]
m = RSS::Maker::Atom::Feed.new
label = AtomLabel.new(m)
label.type = "xhtml"
p [:empty, label.xhtml, label.ensure_xml_content(["x"]).name]
label.xhtml = ["λ"]
p [:wrapped, label.xhtml.name, label.xml_content.children]
label.xml_content = ["ok"]
p [:replaced, label.xml_content.name]
class AtomChannelFixture < RSS::Maker::ChannelBase; end
RSS::Maker::AtomPersons.def_atom_persons(AtomChannelFixture, "author", "authors")
RSS::Maker::AtomTextConstruct.def_atom_text_construct(AtomChannelFixture, "title", "title")
p [:nested, AtomChannelFixture::Authors::Author, AtomChannelFixture::Title]
