# targets: TypeProf::Core::ModuleEntity#on_module_added TypeProf::Core::ModuleEntity#add_module_decl TypeProf::Core::ModuleEntity#add_module_def TypeProf::Core::ModuleEntity#update_type_params TypeProf::Core::ModuleEntity#add_include_decl TypeProf::Core::ModuleEntity#add_include_def TypeProf::Core::ModuleEntity#add_prepend_decl TypeProf::Core::ModuleEntity#add_prepend_def TypeProf::Core::ModuleEntity#remove_include_decl TypeProf::Core::ModuleEntity#remove_include_def TypeProf::Core::ModuleEntity#remove_prepend_decl TypeProf::Core::ModuleEntity#remove_prepend_def TypeProf::Core::ModuleEntity#on_parent_modules_changed TypeProf::Core::ModuleEntity#on_ancestors_updated TypeProf::Core::ModuleEntity#on_inner_modules_changed TypeProf::Core::ModuleEntity#find_superclass_const_read TypeProf::Core::ModuleEntity#update_parent TypeProf::Core::ModuleEntity#remove_module_def TypeProf::Core::ModuleEntity#remove_module_decl TypeProf::Core::ModuleEntity#on_module_removed
require "typeprof"
c = TypeProf::Core
g = c::GlobalEnv.new
m = g.resolve_cpath([:Demo])
decl = c::AST.parse_rbs("api.rbs","class Demo[A]\n include M\n prepend N\nend").first
cls = c::AST.parse_rb("demo.rb","class Demo; include M; prepend N; end").body.stmts.first
inc,prep = decl.members
mix,front = cls.body.stmts
m.on_module_added(g)
m.add_module_decl(g,decl)
m.add_module_def(g,cls)
m.update_type_params
p [:registered,m.exist?,m.type_params,m.module_decls.size,m.module_defs.size]
m.add_include_decl(g,inc)
m.add_include_def(g,mix)
m.add_prepend_decl(g,prep)
m.add_prepend_def(g,front)
m.remove_include_decl(g,inc)
m.remove_include_def(g,mix)
m.remove_prepend_decl(g,prep)
m.remove_prepend_def(g,front)
m.on_parent_modules_changed(g)
m.on_ancestors_updated(g,nil)
m.on_inner_modules_changed(g,:Item)
p [:parent,m.find_superclass_const_read&.class,m.superclass&.cpath]
p [:cycle,m.update_parent(g,cls,nil,[:Demo])&.class]
m.remove_module_def(g,cls)
m.remove_module_decl(g,decl)
m.on_module_removed(g)
g.define_all
p [:released,m.exist?,m.module_defs.size,m.module_decls.size]
