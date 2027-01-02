# targets: REXML::AttlistDecl#[] REXML::AttlistDecl#each REXML::AttlistDecl#element_name REXML::AttlistDecl#include? REXML::AttlistDecl#node_type REXML::AttlistDecl#write REXML::DocType#add REXML::DocType#attribute_of REXML::DocType#attributes_of REXML::DocType#clone REXML::DocType#context REXML::DocType#entities REXML::DocType#entity REXML::DocType#external_id REXML::DocType#name REXML::DocType#namespaces REXML::DocType#node_type REXML::DocType#notation REXML::DocType#notations REXML::DocType#public REXML::DocType#system REXML::DocType#write
require "rexml/document"
d = REXML::Document.new
t = REXML::DocType.new("r", d)
a = REXML::AttlistDecl.new(["r", {"type"=>"text"}, "<!ATTLIST r type CDATA 'text'>"])
t.add(a)
out = +""
a.write(out)
p [:attlist, a.element_name, a.node_type, a["type"], a.include?("missing"), a.each.to_a, out]
p [:kind, t.name, t.node_type, t.clone.name, t.context, t.namespaces]
p [:decl, t.external_id, t.public, t.system, t.notation("missing"), t.notations, t.entity("missing"), t.entities.keys.sort]
p [:attributes, t.attribute_of("r", "type"), t.attributes_of("r").map(&:name)]
xml = +""
t.write(xml)
p [:xml, xml]
