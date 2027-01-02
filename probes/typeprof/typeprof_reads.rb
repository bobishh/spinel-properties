# targets: TypeProf::Core::BaseStaticRead#on_scope_updated TypeProf::Core::ScopedStaticRead#on_cbase_updated TypeProf::Core::BaseStaticRead#cref TypeProf::Core::StaticRead#name TypeProf::Core::ConstRead#cpath TypeProf::Core::StaticRead#followers TypeProf::Core::ConstRead#cdef TypeProf::Core::TypeAliasRead#type_alias_entity TypeProf::Core::ConstRead#check_module TypeProf::Core::TypeAliasRead#check_module TypeProf::Core::ConstRead#resolution_failed TypeProf::Core::TypeAliasRead#resolution_failed TypeProf::Core::ConstRead#update_module TypeProf::Core::TypeAliasRead#update_type_alias TypeProf::Core::StaticRead#resolve TypeProf::Core::StaticRead#propagate TypeProf::Core::GlobalEnv#add_static_eval_queue TypeProf::Core::StaticRead#destroy
require "typeprof"
c = TypeProf::Core
g = c::GlobalEnv.new
roots = c::AST.parse_rbs("demo.rbs","class Box\n type element = Integer\nend\nBox::ITEM: Integer")
roots.each { |r| r.define(g) }
env = roots.first.lenv
base = c::BaseConstRead.new(g,:Box,env.cref,false)
child = c::ScopedConstRead.new(:ITEM,base,false)
ty = c::ScopedTypeAliasRead.new(:element,base,false)
g.define_all
base.on_scope_updated(g)
child.on_cbase_updated(g)
ty.on_cbase_updated(g)
p [:lookup,base.cref.cpath,base.name,base.cpath,base.followers.size,child.cpath,child.cdef&.exist?,ty.type_alias_entity&.exist?]
mod = g.resolve_cpath([:Box])
p [:local,child.check_module(g,mod),ty.check_module(g,mod)]
child.resolution_failed(g)
ty.resolution_failed(g)
p [:cleared,child.cpath,ty.type_alias_entity]
child.update_module(g,[:Box,:ITEM],mod.get_const(:ITEM))
ty.update_type_alias(g,mod.get_type_alias(:element))
base.resolve(g,env.cref,true,false)
base.propagate(g)
g.add_static_eval_queue(:static_read_changed,base)
g.define_all
p [:refresh,child.cpath,ty.type_alias_entity.type.class]
[child,ty,base].each { |r| r.destroy(g) }
p [:removed,mod.static_reads.values.map(&:size)]
