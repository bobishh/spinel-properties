# targets: REXML::Child#bytes REXML::Child#document REXML::Child#next_sibling REXML::Child#next_sibling= REXML::Child#parent REXML::Child#parent= REXML::Child#previous_sibling REXML::Child#previous_sibling= REXML::Child#remove REXML::Child#replace_with
require "rexml/document"
doc = REXML::Document.new("<r><a/>text<b/></r>")
r = doc.root
t = r.children[1]
p [:links, t.document == doc, t.parent == r, t.next_sibling.name, t.previous_sibling.name, t.bytes]
t.previous_sibling = REXML::Element.new("before")
t.next_sibling = REXML::Element.new("after")
p [:insert, r.to_s]
t.replace_with(REXML::Element.new("mid"))
child = r.elements["mid"]
child.remove
p [:remove, child.parent.nil?, r.to_s]
child.parent = r
p [:parent, child.parent.equal?(r)]
