# targets: REXML::Node#each_recursive REXML::Node#find_first_recursive REXML::Node#indent REXML::Node#index_in_parent REXML::Node#next_sibling_node REXML::Node#parent? REXML::Node#previous_sibling_node REXML::Node#to_s
require "rexml/document"
root = REXML::Document.new("<r><a/><b><c/></b><d/></r>").root
seen = []
root.each_recursive { |e| seen << e.name }
x = root.find_first_recursive { |e| e.name == "b" }
p [:walk, seen, x.index_in_parent, x.previous_sibling_node.name, x.next_sibling_node.name]
out = +""
x.indent(out, 2)
p [:text, out, x.to_s, REXML::Text.new("t").parent?]
