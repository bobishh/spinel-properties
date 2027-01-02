# targets: Gem::NoAliasYAMLTree#register Gem::NoAliasYAMLTree#visit_Hash Gem::NoAliasYAMLTree#visit_String
require "rubygems"
require "psych"
require "rubygems/psych_tree"
emitter = Psych::TreeBuilder.new
visitor = Gem::NoAliasYAMLTree.create({}, emitter)
visitor.start
["=", "blue"].each do |text|
  emitter.start_document([], [], true)
  node = visitor.visit_String(text)
  p [node.value, node.style, node.tag]
  p visitor.register(text, node)
  emitter.end_document(true)
end
emitter.start_document([], [], true)
visitor.visit_Hash({"present" => false, "omit" => nil, "qty" => 2})
emitter.end_document(true)
p visitor.tree.children.last.root.children.map(&:value)
