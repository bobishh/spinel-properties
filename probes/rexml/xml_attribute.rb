# targets: REXML::Attribute#== REXML::Attribute#clone REXML::Attribute#doctype REXML::Attribute#document REXML::Attribute#element REXML::Attribute#element= REXML::Attribute#hash REXML::Attribute#inspect REXML::Attribute#namespace REXML::Attribute#node_type REXML::Attribute#normalized= REXML::Attribute#prefix REXML::Attribute#remove REXML::Attribute#to_s REXML::Attribute#to_string REXML::Attribute#value REXML::Attribute#write REXML::Attribute#xpath
require "rexml/document"
doc = REXML::Document.new("<r xmlns:p='urn:local' p:a='z'/>")
e = doc.root
x = e.attributes.get_attribute("p:a")
copy = x.clone
p [:name, x.prefix, x.namespace, x.xpath, x.node_type, x.element == e, x.document == doc, x.doctype]
p [:copy, x == copy, x.hash == copy.hash, x.inspect, x.to_s, x.to_string, x.value]
x.normalized = "changed"
out = +""
x.write(out)
x.remove
copy.element = e
p [:edit, out, e.to_s, copy.element == e]
