# targets: TypeProf::Core::AST::Node#traverse TypeProf::Core::ChangeSet#new_covariant_vertex TypeProf::Core::ChangeSet#new_contravariant_vertex TypeProf::Core::AST::SigTyInstanceNode#covariant_vertex0 TypeProf::Core::AST::SigTyInstanceNode#contravariant_vertex0 TypeProf::Core::AST::SigTyInstanceNode#typecheck TypeProf::Core::ChangeSet#covariant_types TypeProf::Core::ChangeSet#contravariant_types TypeProf::Core::AST::SigTyVarNode#covariant_vertex0 TypeProf::Core::AST::SigTyVarNode#contravariant_vertex0 TypeProf::Core::AST::SigTyVarNode#typecheck TypeProf::Core::AST::SigTyBaseBoolNode#covariant_vertex0 TypeProf::Core::AST::SigTyBaseBoolNode#contravariant_vertex0 TypeProf::Core::AST::SigTyBaseBoolNode#typecheck TypeProf::Core::AST::SigTyBaseNilNode#covariant_vertex0 TypeProf::Core::AST::SigTyBaseNilNode#contravariant_vertex0 TypeProf::Core::AST::SigTyBaseNilNode#typecheck TypeProf::Core::AST::SigTyBaseAnyNode#covariant_vertex0 TypeProf::Core::AST::SigTyBaseAnyNode#contravariant_vertex0 TypeProf::Core::AST::SigTyBaseAnyNode#typecheck TypeProf::Core::AST::SigTyOptionalNode#covariant_vertex0 TypeProf::Core::AST::SigTyOptionalNode#contravariant_vertex0 TypeProf::Core::AST::SigTyOptionalNode#typecheck TypeProf::Core::AST::SigTyBaseSelfNode#covariant_vertex0 TypeProf::Core::AST::SigTyBaseSelfNode#contravariant_vertex0 TypeProf::Core::AST::SigTyBaseSelfNode#typecheck TypeProf::Core::AST::SigTyBaseInstanceNode#covariant_vertex0 TypeProf::Core::AST::SigTyBaseInstanceNode#contravariant_vertex0 TypeProf::Core::AST::SigTyBaseInstanceNode#typecheck TypeProf::Core::AST::SigTyBaseClassNode#covariant_vertex0 TypeProf::Core::AST::SigTyBaseClassNode#contravariant_vertex0 TypeProf::Core::AST::SigTyBaseClassNode#typecheck TypeProf::Core::AST::SigTyBaseTopNode#covariant_vertex0 TypeProf::Core::AST::SigTyBaseTopNode#contravariant_vertex0 TypeProf::Core::AST::SigTyBaseTopNode#typecheck TypeProf::Core::AST::SigTyBaseBottomNode#covariant_vertex0 TypeProf::Core::AST::SigTyBaseBottomNode#contravariant_vertex0 TypeProf::Core::AST::SigTyBaseBottomNode#typecheck TypeProf::Core::AST::SigTyBaseVoidNode#covariant_vertex0 TypeProf::Core::AST::SigTyBaseVoidNode#contravariant_vertex0 TypeProf::Core::AST::SigTyBaseVoidNode#typecheck TypeProf::Core::AST::SigTyUnionNode#covariant_vertex0 TypeProf::Core::AST::SigTyUnionNode#contravariant_vertex0 TypeProf::Core::AST::SigTyUnionNode#typecheck TypeProf::Core::AST::SigTyIntersectionNode#covariant_vertex0 TypeProf::Core::AST::SigTyIntersectionNode#contravariant_vertex0 TypeProf::Core::AST::SigTyIntersectionNode#typecheck TypeProf::Core::AST::SigTyInterfaceNode#covariant_vertex0 TypeProf::Core::AST::SigTyInterfaceNode#contravariant_vertex0 TypeProf::Core::AST::SigTyInterfaceNode#typecheck TypeProf::Core::AST::SigTyLiteralNode#covariant_vertex0 TypeProf::Core::AST::SigTyLiteralNode#contravariant_vertex0 TypeProf::Core::AST::SigTyLiteralNode#typecheck TypeProf::Core::AST::SigTySingletonNode#covariant_vertex0 TypeProf::Core::AST::SigTySingletonNode#contravariant_vertex0 TypeProf::Core::AST::SigTySingletonNode#typecheck TypeProf::Core::AST::SigTyTupleNode#covariant_vertex0 TypeProf::Core::AST::SigTyTupleNode#contravariant_vertex0 TypeProf::Core::AST::SigTyTupleNode#typecheck TypeProf::Core::AST::SigTyRecordNode#covariant_vertex0 TypeProf::Core::AST::SigTyRecordNode#contravariant_vertex0 TypeProf::Core::AST::SigTyRecordNode#typecheck TypeProf::Core::AST::SigTyProcNode#covariant_vertex0 TypeProf::Core::AST::SigTyProcNode#contravariant_vertex0 TypeProf::Core::AST::SigTyProcNode#typecheck TypeProf::Core::AST::SigTyAliasNode#covariant_vertex0 TypeProf::Core::AST::SigTyAliasNode#contravariant_vertex0 TypeProf::Core::AST::SigTyAliasNode#typecheck TypeProf::Core::AST::SigTyLiteralNode#get_type TypeProf::Core::AST::SigTyNode#covariant_vertex TypeProf::Core::AST::SigTyNode#contravariant_vertex TypeProf::Core::AST.typecheck_for_module TypeProf::Core::AST.typecheck_for_included_modules TypeProf::Core::AST.typecheck_for_prepended_modules
require "typeprof"
core = TypeProf::Core
source = <<~RBS
  module Meta
    def tag: () -> String
  end
  interface _Read[A]
    def read: () -> A
  end
  class Box[A] < Object
    include Meta
    prepend Meta
    @value: A
    @@count: Integer
    attr_reader size: Integer
    attr_writer name: String
    attr_accessor item: A
    def read: (String name, ?Integer n, *A, bool flag, k: Symbol, ?q: nil, **untyped) ?{ (A) -> bool } -> A
    alias get read
    def choose: (A?, self, instance, class, bool, top, bot, nil, untyped) -> void
    def variants: (Integer | String, String & _Read[String], true, :hello, 3, singleton(Box)) -> [A, Integer]
    def records: ({name: String}, ^(Integer) -> String, opt[String]) -> String?
  end
  type opt[A] = A?
  NOTE: String
  $note: String
RBS
roots = core::AST.parse_rbs("demo.rbs",source)
g = core::GlobalEnv.new
nodes = {}
roots.each do |root|
  root.define(g)
  root.traverse { |phase,n| nodes[n.class] ||= n if phase == :enter && n.is_a?(core::AST::SigTyNode) }
end
g.define_all
actual = core::Source.new(g.str_type)
nodes.values.each do |node|
  changes = core::ChangeSet.new(node,core::Vertex.new(:target))
  subst = core::Type.default_param_map(g,g.str_type)
  subst[:A] = core::Vertex.new(:A)
  v = changes.new_covariant_vertex(g,node)
  w = changes.new_contravariant_vertex(g,node)
  node.covariant_vertex0(g,changes,v,subst)
  node.contravariant_vertex0(g,changes,w,subst)
  ok = node.typecheck(g,changes,actual,subst)
  changes.reinstall(g)
  p [:variance,node.class,v.show,w.show,ok,changes.covariant_types.size,changes.contravariant_types.size]
end
literal = nodes.fetch(core::AST::SigTyLiteralNode)
p [:literal, literal.get_type(g).show]
c = core::ChangeSet.new(literal,core::Vertex.new(:target))
p [:vertices,literal.covariant_vertex(g,c,{}).show,literal.contravariant_vertex(g,c,{}).show]
p [:matching,core::AST.typecheck_for_module(g,c,g.mod_str,[],actual,{})]
p [:included,core::AST.typecheck_for_included_modules(g,c,g.str_type,g.mod_object,[],{})]
p [:prepended,core::AST.typecheck_for_prepended_modules(g,c,g.str_type,g.mod_object,[],{})]
