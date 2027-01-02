# targets: Psych::Visitors::YAMLTree::Registrar#id_for Psych::Visitors::YAMLTree::Registrar#key? Psych::Visitors::YAMLTree::Registrar#node_for Psych::Visitors::YAMLTree::Registrar#register
require "psych"
r = Psych::Visitors::YAMLTree::Registrar.new
a = +"item"
b = +"item"
node = Psych::Nodes::Scalar.new(a)
p [:initial, r.key?(a), r.node_for(a)]
r.register(a, node)
p [:identity, r.key?(a), r.key?(b), r.node_for(a).equal?(node), r.node_for(b)]
p [:id, r.id_for(a), r.id_for(b), r.id_for(a)]
