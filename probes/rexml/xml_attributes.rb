# targets: REXML::Attributes#<< REXML::Attributes#[] REXML::Attributes#[]= REXML::Attributes#add REXML::Attributes#delete REXML::Attributes#delete_all REXML::Attributes#each REXML::Attributes#each_attribute REXML::Attributes#get_attribute REXML::Attributes#get_attribute_ns REXML::Attributes#length REXML::Attributes#namespaces REXML::Attributes#prefixes REXML::Attributes#size REXML::Attributes#to_a
require "rexml/document"
root = REXML::Document.new("<r xmlns:p='urn:local' p:a='1'/>").root
a = root.attributes
a["b"] = "2"
a << REXML::Attribute.new("c", "3")
a.add(REXML::Attribute.new("d", "4"))
p [:lookup, a["b"], a.get_attribute("none"), a.get_attribute_ns("urn:local", "a").value]
p [:size, a.size, a.length, a.namespaces, a.prefixes]
pairs = []
a.each { |k,v| pairs << [k,v] }
a.each_attribute { |attr| pairs << attr.name }
p [:attrs, pairs, a.to_a.map(&:name)]
a.delete("b")
a.delete_all("c")
p [:removed, root.to_s]
