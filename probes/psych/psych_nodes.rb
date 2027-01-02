# targets: Psych::Nodes::Node#alias? Psych::Nodes::Node#children Psych::Nodes::Node#document? Psych::Nodes::Node#each Psych::Nodes::Node#end_column Psych::Nodes::Node#end_column= Psych::Nodes::Node#end_line Psych::Nodes::Node#end_line= Psych::Nodes::Node#mapping? Psych::Nodes::Node#scalar? Psych::Nodes::Node#sequence? Psych::Nodes::Node#start_column Psych::Nodes::Node#start_column= Psych::Nodes::Node#start_line Psych::Nodes::Node#start_line= Psych::Nodes::Node#stream? Psych::Nodes::Node#tag Psych::Nodes::Node#to_ruby Psych::Nodes::Node#to_yaml Psych::Nodes::Node#transform Psych::Nodes::Node#yaml Psych::Nodes::Stream#stream? Psych::Nodes::Document#document? Psych::Nodes::Mapping#mapping? Psych::Nodes::Sequence#sequence? Psych::Nodes::Scalar#scalar? Psych::Nodes::Alias#alias?
require "psych"
tree = Psych.parse_stream("---\na: [&x 1, *x]\n")
tree.each do |node|
  p [:kind, node.class, node.alias?, node.document?, node.mapping?, node.scalar?, node.sequence?, node.stream?]
  p [:position, node.start_line, node.start_column, node.end_line, node.end_column, node.tag]
end
p [:tree, tree.children.length, tree.to_ruby, tree.transform, tree.yaml, tree.to_yaml]
tree.start_line = 1
tree.end_line = 3
tree.start_column = 4
tree.end_column = 5
p [:reposition, tree.start_line, tree.start_column, tree.end_line, tree.end_column]
