# targets: REXML::Parent#<< REXML::Parent#[]= REXML::Parent#add REXML::Parent#children REXML::Parent#deep_clone REXML::Parent#delete REXML::Parent#delete_at REXML::Parent#delete_if REXML::Parent#each REXML::Parent#each_child REXML::Parent#each_index REXML::Parent#index REXML::Parent#insert_after REXML::Parent#insert_before REXML::Parent#length REXML::Parent#parent? REXML::Parent#push REXML::Parent#replace_child REXML::Parent#size REXML::Parent#to_a REXML::Parent#unshift
require "rexml/document"
root = REXML::Element.new("r")
a = root.add(REXML::Element.new("a"))
root << REXML::Element.new("b")
root.push(REXML::Element.new("c"))
root.unshift(REXML::Element.new("first"))
p [:order, root.parent?, root.size, root.length, root.children.map(&:name), root.index(a)]
seen = []
root.each { |x| seen << x.name }
root.each_child { |x| seen << x.name }
root.each_index { |i| seen << i }
p [:iterations, seen, root.to_a.map(&:name)]
copy = root.deep_clone
root.insert_before(a, REXML::Element.new("before"))
root.insert_after(a, REXML::Element.new("after"))
root[0] = REXML::Element.new("start")
root.replace_child(a, REXML::Element.new("new"))
p [:changed, root.to_s, copy.to_s]
root.delete_at(-1)
root.delete_if { |x| x.name == "before" }
root.delete(root.children.first)
p [:deleted, root.to_s]
