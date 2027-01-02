# targets: RBS::Prototype::RB#parse RBS::Prototype::RB#decls RBS::Prototype::RB#source_decls RBS::Prototype::RB#toplevel_members RBS::Prototype::RB#current_accessibility RBS::Prototype::RB#private RBS::Prototype::RB#is_accessibility? RBS::Prototype::RB#public RBS::Prototype::RB#find_def_index_by_name RBS::Prototype::RB#remove_unnecessary_accessibility_methods! RBS::Prototype::RB#sort_members! RBS::Prototype::RB::Context.initial RBS::Prototype::RB::Context#enter_namespace RBS::Prototype::RB::Context#update RBS::Prototype::RB::Context#method_kind RBS::Prototype::RB::Context#attribute_kind RBS::Prototype::RB#const_to_name RBS::Prototype::RB#const_to_name! RBS::Prototype::RB#process RBS::Prototype::RB#process_children RBS::Prototype::RB#function_type_from_body RBS::Prototype::RB#function_return_type_from_body RBS::Prototype::RB#block_type RBS::Prototype::RB#if_unless_type RBS::Prototype::RB#body_type RBS::Prototype::RB#literal_to_symbol RBS::Prototype::RB#node_type RBS::Prototype::RB#param_type RBS::Prototype::RB#literal_to_type RBS::Prototype::RB#types_to_union_type RBS::Prototype::RB#range_element_type RBS::Prototype::NodeUsage#conditional_nodes RBS::Prototype::NodeUsage#each_conditional_node RBS::Prototype::NodeUsage#calculate
require "rbs"
rb = RBS::Prototype::RB.new
source = "class Demo; attr_reader :name; private; def f(x, n=1); x ? true : false; end; public; def g; 2; end; end"
rb.parse(source)
members = rb.decls.first.members.dup
p [:decls,rb.source_decls.map{|d| d.name.to_s},rb.toplevel_members&.size,members.map(&:class)]
p [:access,rb.current_accessibility(members).class,rb.is_accessibility?(rb.private),rb.is_accessibility?(rb.public)]
p [:methods,rb.find_def_index_by_name(members,:g).first,rb.find_def_index_by_name(members,:none)]
members.concat([rb.public,rb.private])
rb.remove_unnecessary_accessibility_methods!(members)
rb.sort_members!(members)
p [:ordered,members.map{|m| m.respond_to?(:name) ? m.name : m.class}]
ctx = RBS::Prototype::RB::Context.initial
child = ctx.enter_namespace(RBS::Namespace.parse("Demo::"))
[ctx,child.update(singleton: true),child.update(module_function: true)].each do |c|
  p [:context,c.namespace.to_s,c.method_kind,c.attribute_kind]
end
tree = ->(text) { RubyVM::AbstractSyntaxTree.parse(text).children.last }
const = tree.call("Demo::Box")
p [:name,rb.const_to_name(const,context: ctx).to_s,rb.const_to_name!(const).to_s]
nodes = []
rb.process(tree.call("class Sample; end"),decls: nodes,comments: {},context: ctx)
rb.process_children(tree.call("class A; end; class B; end"),decls: nodes,comments: {},context: ctx)
p [:classes,nodes.map{|n| n.name.to_s}]
args = tree.call("def result(a); b = 1; a ? 1 : 2; end").children.last
body = args.children.last
p [:return,rb.function_type_from_body(args,:result).class,rb.function_return_type_from_body(args).to_s]
p [:conditional,rb.block_type(body).to_s,rb.if_unless_type(body.children.last).to_s,rb.body_type(nil).to_s]
types = [":key",'"label"',"3","4","nil"].map do |src|
  node = tree.call(src)
  p [:literal,src,rb.literal_to_symbol(node),rb.node_type(node).to_s,rb.param_type(node).to_s]
  rb.literal_to_type(node)
end
p [:union,rb.types_to_union_type(types+types).to_s,rb.range_element_type(types[2,2]).to_s]
test = tree.call("if a && b; true; else; false; end")
usage = RBS::Prototype::NodeUsage.new(test)
p [:usage,usage.conditional_nodes.size,usage.each_conditional_node.map(&:type)]
usage.calculate(test,conditional: true)
p [:updated,usage.conditional_nodes.include?(test)]
