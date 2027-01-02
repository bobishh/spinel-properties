# targets: REXML::Element#[] REXML::Element#add_attribute REXML::Element#add_attributes REXML::Element#add_element REXML::Element#add_namespace REXML::Element#add_text REXML::Element#attribute REXML::Element#attributes REXML::Element#cdatas REXML::Element#clone REXML::Element#comments REXML::Element#context REXML::Element#context= REXML::Element#delete_attribute REXML::Element#delete_element REXML::Element#delete_namespace REXML::Element#document REXML::Element#each_element REXML::Element#each_element_with_attribute REXML::Element#each_element_with_text REXML::Element#elements REXML::Element#get_elements REXML::Element#get_text REXML::Element#has_attributes? REXML::Element#has_elements? REXML::Element#has_text? REXML::Element#ignore_whitespace_nodes REXML::Element#inspect REXML::Element#instructions REXML::Element#namespace REXML::Element#namespaces REXML::Element#next_element REXML::Element#node_type REXML::Element#prefixes REXML::Element#previous_element REXML::Element#raw REXML::Element#root REXML::Element#root_node REXML::Element#text REXML::Element#text= REXML::Element#texts REXML::Element#whitespace REXML::Element#write REXML::Element#xpath
require "rexml/document"
d = REXML::Document.new("<r><a id='1'>text</a><!--note--><b/><![CDATA[raw]]><?pi test?></r>")
r = d.root
x = r.elements[1]
p [:tree, x.root == r, x.root_node == d, x.document == d, x.node_type, x.xpath, x.inspect]
p [:siblings, x.previous_element.nil?, x.next_element.name, x.has_attributes?, x.has_elements?, x.has_text?]
p [:text, x.text, x.get_text.value, x.texts.size, r.cdatas.size, r.comments.size, r.instructions.size]
p [:config, x.context, x.raw, x.whitespace, x.ignore_whitespace_nodes]
x.context = {}
x.add_namespace("p", "urn:local")
p [:ns, x.namespace("p"), x.namespaces, x.prefixes]
x.delete_namespace("p")
x.add_attribute("y","2")
x.add_attributes({"z"=>"3"})
p [:attrs, x["id"], x.attributes.size, x.attribute("y").value]
x.delete_attribute("y")
seen = []
r.each_element { |e| seen << e.name }
r.each_element_with_attribute("id") { |e| seen << e.name }
r.each_element_with_text("text") { |e| seen << e.name }
p [:select, seen, r.get_elements("missing")]
n = r.add_element("c")
n.add_text("more")
n.text = "other"
p [:clone, n.clone.to_s, n.text]
r.delete_element("b")
out = +""
r.write(out)
p [:result, out]
