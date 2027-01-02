# targets: Prism::Node#accept Prism::Node#child_nodes Prism::Node#comment_targets Prism::Node#compact_child_nodes Prism::Node#deconstruct Prism::Node#deprecated Prism::Node#each_child_node Prism::Node#inspect Prism::Node#type Prism::Node.fields Prism::Node.type
require "prism"
node = Prism.parse("42").value.statements.body.first
p [:deprecation, node.deprecated(:type)]
# Invoke the abstract implementations on a concrete node with a valid inspector.
[:child_nodes, :comment_targets, :compact_child_nodes, :deconstruct, :each_child_node, :inspect, :type].each do |name|
  begin
    p [:abstract, name, Prism::Node.instance_method(name).bind(node).call]
  rescue NoMethodError => e
    p [:abstract, name, e.class]
  end
end
begin
  p [:visitor, Prism::Node.instance_method(:accept).bind(node).call(Prism::Visitor.new)]
rescue NoMethodError => e
  p [:visitor, e.class]
end
begin
  p [:fields, Prism::Node.fields]
rescue NoMethodError => e
  p [:fields, e.class]
end
begin
  p [:type, Prism::Node.type]
rescue NoMethodError => e
  p [:type, e.class]
end
