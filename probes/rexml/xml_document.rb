# targets: REXML::Document#<< REXML::Document#add REXML::Document#add_element REXML::Document#clone REXML::Document#doctype REXML::Document#document REXML::Document#encoding REXML::Document#entity_expansion_count REXML::Document#expanded_name REXML::Document#name REXML::Document#node_type REXML::Document#root REXML::Document#stand_alone? REXML::Document#version REXML::Document#write REXML::Document#xml_decl
require "rexml/document"
d = REXML::Document.new
d.add(REXML::XMLDecl.new("1.0", "UTF-8"))
d << REXML::Comment.new("note")
root = d.add_element("box")
p [:document, d.node_type, d.document.equal?(d), d.root == root, d.clone.root.nil?, d.name, d.expanded_name]
p [:meta, d.doctype, d.encoding, d.xml_decl.version, d.version, d.stand_alone?, d.entity_expansion_count]
out = +""
d.write(out)
p [:write, out]
begin
  d.add_element("extra")
rescue RuntimeError => e
  p [:multiple, e.class]
end
