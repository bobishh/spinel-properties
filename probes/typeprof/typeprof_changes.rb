# targets: TypeProf::Core::ChangeSet#add_depended_method_entity TypeProf::Core::ChangeSet#add_depended_static_read TypeProf::Core::ChangeSet#add_depended_superclass TypeProf::Core::ChangeSet#add_depended_value_entity TypeProf::Core::ChangeSet#new_vertex TypeProf::Core::ChangeSet#add_edge TypeProf::Core::ChangeSet#add_diagnostic TypeProf::Core::ChangeSet#copy_from TypeProf::Core::ChangeSet#reuse
require "typeprof"
c = TypeProf::Core
g = c::GlobalEnv.new
node = c::AST.parse_rb("demo.rb","Demo").body.stmts.first
node.define(g)
g.define_all
box = c::ConstReadBox.new(node,g,node.static_ret)
changes = c::ChangeSet.new(node,box)
mod = g.resolve_cpath([:Demo])
value = g.resolve_const([:Demo])
method = g.resolve_method([:Demo],false,:item)
changes.add_depended_method_entity(method)
changes.add_depended_static_read(c::BaseConstRead.new(g,:Other,node.lenv.cref,false))
changes.add_depended_superclass(mod)
changes.add_depended_value_entity(value)
v = changes.new_vertex(g,node,c::Source.new(g.int_type))
changes.add_edge(g,v,box.ret)
changes.add_diagnostic(:code_range,"unknown")
changes.reinstall(g)
p [:connected,method.method_call_boxes.size,value.read_boxes.size,mod.subclass_checks.size,box.ret.show,changes.diagnostics.map(&:msg)]
copy = c::ChangeSet.new(node,box)
copy.copy_from(changes)
copy.reuse(node)
p [:snapshot,copy.edges.size,copy.diagnostics.size]
changes.reinstall(g)
p [:clear,method.method_call_boxes.size,value.read_boxes.size,mod.subclass_checks.size,box.ret.show,changes.diagnostics.size]
