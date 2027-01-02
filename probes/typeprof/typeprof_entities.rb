# targets: TypeProf::Core::GlobalEnv#resolve_gvar TypeProf::Core::ValueEntity#add_def TypeProf::Core::ValueEntity#add_decl TypeProf::Core::ValueEntity#exist? TypeProf::Core::ValueEntity#decls TypeProf::Core::ValueEntity#defs TypeProf::Core::ValueEntity#read_boxes TypeProf::Core::ValueEntity#vtx TypeProf::Core::ValueEntity#remove_def TypeProf::Core::ValueEntity#remove_decl TypeProf::Core::TypeAliasEntity#add_decl TypeProf::Core::TypeAliasEntity#exist? TypeProf::Core::TypeAliasEntity#decls TypeProf::Core::TypeAliasEntity#type TypeProf::Core::TypeAliasEntity#remove_decl TypeProf::Core::AST::Node#install TypeProf::Core::GlobalEnv#run_all TypeProf::Core::MethodEntity#defs TypeProf::Core::MethodEntity#decls TypeProf::Core::MethodEntity#exist? TypeProf::Core::MethodEntity#method_call_boxes TypeProf::Core::MethodDefBox#show TypeProf::Core::MethodDeclBox#show TypeProf::Core::MethodEntity#add_alias TypeProf::Core::MethodEntity#add_decl TypeProf::Core::MethodEntity#add_def TypeProf::Core::MethodEntity#builtin TypeProf::Core::MethodEntity#builtin= TypeProf::Core::MethodEntity#aliases TypeProf::Core::MethodEntity#add_run_all_mdefs TypeProf::Core::MethodEntity#add_run_all_method_call_boxes TypeProf::Core::MethodEntity#remove_alias TypeProf::Core::MethodEntity#remove_decl TypeProf::Core::MethodEntity#remove_def
require "typeprof"
core = TypeProf::Core
g = core::GlobalEnv.new
rbs = core::AST.parse_rbs("demo.rbs", "type sample = Integer\nA: Integer\nclass Box\n def show: () -> String\nend")
rb = core::AST.parse_rb("demo.rb", "A = 1; class Box; def show; 'hello'; end; end")
ta,constant,box = rbs
var = g.resolve_gvar(:$a)
var.add_def(rb.body.stmts.first)
var.add_decl(constant)
p [:global,var.exist?,var.decls.size,var.defs.size,var.read_boxes.size,var.vtx.show]
var.remove_def(rb.body.stmts.first)
var.remove_decl(constant)
p [:cleared,var.exist?]
entity = g.resolve_type_alias([],:sample)
entity.add_decl(ta)
p [:alias, entity.exist?,entity.decls.size,entity.type.class]
entity.remove_decl(ta)
p [:no_alias, entity.exist?,entity.type]
rb.define(g)
box.define(g)
g.define_all
rb.install(g)
box.install(g)
g.run_all
method = g.resolve_method([:Box],false,:show)
definition = method.defs.to_a.first
declaration = method.decls.to_a.first
p [:method,method.exist?,method.method_call_boxes.size,definition.show(false),declaration.show]
copy = g.resolve_method([:Box],false,:copy)
copy.add_alias(rb,:show)
copy.add_decl(declaration)
copy.add_def(definition)
copy.builtin = method.builtin
p [:copy,copy.exist?,copy.aliases.values,copy.builtin&.class]
copy.add_run_all_mdefs(g)
copy.add_run_all_method_call_boxes(g)
g.run_all
copy.remove_alias(rb)
copy.remove_decl(declaration)
copy.remove_def(definition)
p [:remove,copy.exist?,copy.aliases.size]
begin
  copy.remove_def(definition)
rescue RuntimeError => e
  p [:duplicate_remove,e.class]
end
