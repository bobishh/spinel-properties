# targets: RBS::Prototype::RBI#parse RBS::Prototype::RBI#decls RBS::Prototype::RBI#modules RBS::Prototype::RBI#current_module RBS::Prototype::RBI#process RBS::Prototype::RBI#push_module RBS::Prototype::RBI#push_class RBS::Prototype::RBI#current_namespace RBS::Prototype::RBI#nested_name RBS::Prototype::RBI#current_module! RBS::Prototype::RBI#const_to_name RBS::Prototype::RBI#call_node? RBS::Prototype::RBI#type_of RBS::Prototype::RBI#type_of0 RBS::Prototype::RBI#proc_type? RBS::Prototype::RBI#push_sig RBS::Prototype::RBI#last_sig RBS::Prototype::RBI#pop_sig RBS::Prototype::RBI#join_comments RBS::Prototype::RBI#each_child RBS::Prototype::RBI#each_arg RBS::Prototype::RBI#node_to_hash RBS::Prototype::RBI#method_type RBS::Prototype::RBI#parse_params
require "rbs"
rbi = RBS::Prototype::RBI.new
rbi.parse("class Demo; sig { params(n: Integer).returns(String) }; def show(n); end; end")
p [:declared,rbi.decls.map{|decl| [decl.name.to_s,decl.members.map(&:class)]},rbi.modules.size,rbi.current_module]
node = ->(text) { RubyVM::AbstractSyntaxTree.parse(text).children.last }
rbi.process(node.call("module A; end"),comments: {})
rbi.push_module(node.call("Outer"),comment: nil) do
  rbi.push_class(node.call("Inner"),node.call("Object"),comment: nil) do
    p [:nested,rbi.current_namespace.to_s,rbi.nested_name(node.call("Leaf")).to_s,rbi.current_module!.name.to_s]
  end
end
p [:resolved,rbi.const_to_name(node.call("A::B")).to_s]
type = node.call("T.nilable(Integer)")
p [:type,rbi.call_node?(type,name: :nilable),rbi.type_of(type,variables: []).to_s,rbi.type_of0(type,variables: []).to_s]
p [:proc,rbi.proc_type?(node.call("T.proc.params(x: String).void"))]
rbi.push_sig(type)
p [:stack,rbi.last_sig.size,rbi.pop_sig.map(&:type),rbi.last_sig]
p [:comment,rbi.join_comments([type],{0=>RBS::AST::Comment.new(string: "demo",location: nil)}).string]
children = []
rbi.each_child(type) { |n| children << n.type }
p [:nodes,children,rbi.each_arg(type.children.last).map(&:type)]
scope = node.call("def show(n); end").children.last
chain = node.call("params(n: Integer).returns(String)")
args = chain.children.first.children.last
p [:hash,rbi.node_to_hash(args.children.first).keys]
method_type = rbi.method_type(scope,chain,variables: [],overloads: false)
p [:method,method_type.to_s]
result = rbi.parse_params(scope,args,method_type,variables: [],overloads: false)
p [:params,result.class,result.to_s]
begin
  rbi.current_module!
rescue RuntimeError => e
  p [:outside,e.class]
end
