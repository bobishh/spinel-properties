# targets: TypeProf::Core::AST::Node#define TypeProf::Core::GlobalEnv#define_all TypeProf::Core::GlobalEnv#run_count= TypeProf::Core::GlobalEnv#resolve_cpath TypeProf::Core::ModuleEntity#get_cname TypeProf::Core::ModuleEntity#outer_module TypeProf::Core::ModuleEntity#exist? TypeProf::Core::ModuleEntity#module? TypeProf::Core::ModuleEntity#interface? TypeProf::Core::ModuleEntity#type_params TypeProf::Core::ModuleEntity#included_modules TypeProf::Core::ModuleEntity#prepended_modules TypeProf::Core::ModuleEntity#superclass TypeProf::Core::ModuleEntity#superclass_type_args TypeProf::Core::ModuleEntity#child_modules TypeProf::Core::ModuleEntity#self_types TypeProf::Core::ModuleEntity#inner_modules TypeProf::Core::ModuleEntity#module_decls TypeProf::Core::ModuleEntity#module_defs TypeProf::Core::ModuleEntity#get_method TypeProf::Core::GlobalEnv#resolve_method TypeProf::Core::ModuleEntity#methods TypeProf::Core::ModuleEntity#get_const TypeProf::Core::GlobalEnv#resolve_const TypeProf::Core::ModuleEntity#consts TypeProf::Core::ModuleEntity#get_ivar TypeProf::Core::GlobalEnv#resolve_ivar TypeProf::Core::ModuleEntity#ivars TypeProf::Core::ModuleEntity#get_cvar TypeProf::Core::GlobalEnv#resolve_cvar TypeProf::Core::ModuleEntity#cvars TypeProf::Core::ModuleEntity#get_type_alias TypeProf::Core::GlobalEnv#resolve_type_alias TypeProf::Core::ModuleEntity#type_aliases TypeProf::Core::ModuleEntity#ivar_reads TypeProf::Core::ModuleEntity#cvar_reads TypeProf::Core::ModuleEntity#static_reads TypeProf::Core::ModuleEntity#subclass_checks TypeProf::Core::ModuleEntity#each_descendant TypeProf::Core::GlobalEnv#each_direct_superclass TypeProf::Core::GlobalEnv#each_superclass TypeProf::Core::GlobalEnv#each_included_module TypeProf::Core::GlobalEnv#get_superclass TypeProf::Core::ModuleEntity#pretty_print TypeProf::Core::ModuleEntity#get_vertexes TypeProf::Core::GlobalEnv#get_vertexes TypeProf::Core::GlobalEnv#run_count TypeProf::Core::GlobalEnv#add_diagnostic_path TypeProf::Core::GlobalEnv#process_diagnostic_paths TypeProf::Core::AST::Node#undefine
require "typeprof"
require "pp"
core = TypeProf::Core
g = core::GlobalEnv.new
sig = "module Meta\nend\nclass Box[A] < Object\n include Meta\n prepend Meta\nend\ninterface _Read\nend"
roots = core::AST.parse_rbs("demo.rbs", sig)
roots.each { |decl| decl.define(g) }
g.define_all
g.run_count = 0
m = g.resolve_cpath([:Box])
p [:declared, m.cpath, m.get_cname, m.outer_module.cpath, m.exist?, m.module?, m.interface?, m.type_params]
p [:mixins, m.included_modules.values.map(&:cpath), m.prepended_modules.values.map(&:cpath), g.resolve_cpath([:Meta]).module?, g.resolve_cpath([:_Read]).interface?]
p [:parent, m.superclass&.cpath, m.superclass_type_args&.size, m.child_modules.size, m.self_types.size]
p [:children, m.inner_modules.size, m.module_decls.size, m.module_defs.size]
p [:method, m.get_method(false,:read).equal?(g.resolve_method([:Box],false,:read)), m.methods[false].keys]
p [:const, m.get_const(:ITEM).equal?(g.resolve_const([:Box,:ITEM])), m.consts.keys]
p [:ivar, m.get_ivar(false,:@item).equal?(g.resolve_ivar([:Box],false,:@item)), m.ivars[false].keys]
p [:cvar, m.get_cvar(:@@item).equal?(g.resolve_cvar([:Box],:@@item)), m.cvars.keys]
p [:alias, m.get_type_alias(:t).equal?(g.resolve_type_alias([:Box],:t)), m.type_aliases.keys]
p [:reads, m.ivar_reads.size,m.cvar_reads.size,m.static_reads.size,m.subclass_checks.size]
m.each_descendant { |child| p [:descendant, child.cpath] }
g.each_direct_superclass(m,false) { |parent,flag| p [:direct, parent.cpath,flag] }
g.each_superclass(m,false) { |parent,flag| p [:ancestor,parent.cpath,flag] }
g.each_included_module(m) { |parent,flag| p [:include, parent.cpath,flag] }
p [:superclass, g.get_superclass(false,m).last&.cpath]
fmt = PP.new(+"")
m.pretty_print(fmt)
fmt.flush
p [:printed, fmt.output]
list = []
m.get_vertexes(list)
all = []
g.get_vertexes(all)
p [:graph,list.size,all.size, g.run_count]
g.add_diagnostic_path("demo.rb")
g.process_diagnostic_paths { |file| p [:report,file]; true }
g.process_diagnostic_paths { |file| p [:pending,file]; true }
roots.reverse_each { |root| root.undefine(g) }
g.define_all
p [:deleted, m.exist?, m.module_decls.size]
