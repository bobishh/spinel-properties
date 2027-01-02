# targets: TypeProf::Core::ChangeSet#add_escape_box TypeProf::Core::LocalEnv#add_return_box TypeProf::Core::LocalEnv#add_next_box TypeProf::Core::LocalEnv#return_boxes TypeProf::Core::LocalEnv#next_boxes TypeProf::Core::EscapeBox#ret TypeProf::Core::EscapeBox#a_ret TypeProf::Core::EscapeBox#run0 TypeProf::Core::EscapeBox#wrong_return_type TypeProf::Core::ChangeSet#add_method_decl_box TypeProf::Core::ChangeSet#add_method_def_box TypeProf::Core::ChangeSet#add_method_alias_box TypeProf::Core::GlobalEnv#get_instance_type TypeProf::Core::GlobalEnv#get_superclass_type TypeProf::Core::ChangeSet#add_method_call_box TypeProf::Core::MethodDeclBox#node= TypeProf::Core::MethodDefBox#node= TypeProf::Core::MethodAliasBox#node= TypeProf::Core::MethodDeclBox#node TypeProf::Core::MethodDeclBox#mid TypeProf::Core::MethodDeclBox#cpath TypeProf::Core::MethodDeclBox#singleton TypeProf::Core::MethodDeclBox#overloading TypeProf::Core::MethodDeclBox#method_types TypeProf::Core::MethodDeclBox#ret TypeProf::Core::MethodDefBox#node TypeProf::Core::MethodDefBox#mid TypeProf::Core::MethodDefBox#cpath TypeProf::Core::MethodDefBox#singleton TypeProf::Core::MethodDefBox#f_args TypeProf::Core::MethodDefBox#ret TypeProf::Core::MethodAliasBox#node TypeProf::Core::MethodAliasBox#old_mid TypeProf::Core::MethodAliasBox#new_mid TypeProf::Core::MethodAliasBox#cpath TypeProf::Core::MethodAliasBox#singleton TypeProf::Core::MethodAliasBox#ret TypeProf::Core::MethodCallBox#recv TypeProf::Core::MethodCallBox#mid TypeProf::Core::MethodCallBox#ret TypeProf::Core::MethodDeclBox#match_arguments? TypeProf::Core::MethodDeclBox#resolve_overload TypeProf::Core::MethodDeclBox#resolve_overloads TypeProf::Core::MethodDefBox#pass_arguments TypeProf::Core::MethodDefBox#call TypeProf::Core::MethodCallBox#resolve TypeProf::Core::MethodCallBox#resolve_included_modules TypeProf::Core::MethodCallBox#resolve_prepended_modules TypeProf::Core::MethodCallBox#resolve_subclasses TypeProf::Core::MethodDefBox#run0 TypeProf::Core::MethodAliasBox#run0 TypeProf::Core::MethodCallBox#run0 TypeProf::Core::MethodAliasBox#destroy TypeProf::Core::MethodDefBox#destroy TypeProf::Core::MethodDeclBox#destroy
require "typeprof"
c = TypeProf::Core
g = c::GlobalEnv.new
decl = c::AST.parse_rbs("api.rbs","class Demo\n def item: () -> bool\nend").first
decl.define(g)
g.define_all
raw = c::AST.parse_rb("demo.rb","def item; true; end; alias value item; item")
method,renamed,call = raw.body.stmts
changes = c::ChangeSet.new(method,nil)
ret = changes.add_escape_box(g,c::Source.new(g.true_type))
raw.lenv.add_return_box(ret)
raw.lenv.add_next_box(ret)
p [:control,raw.lenv.return_boxes.size,raw.lenv.next_boxes.size,ret.ret.show,ret.a_ret.show]
ret.run0(g,ret.changes)
ret.wrong_return_type("Integer",changes)
signature = decl.members.first
s = changes.add_method_decl_box(g,[:Demo],false,:item,signature.method_types,false)
d = changes.add_method_def_box(g,[:Demo],false,:item,c::FormalArguments::Empty,[ret])
a = changes.add_method_alias_box(g,[:Demo],false,:value,:item)
args = c::ActualArguments.new([],[],nil,nil)
mod = g.resolve_cpath([:Demo])
ty = g.get_instance_type(mod,[],changes,{},nil)
p [:type,ty.show,g.get_superclass_type(ty,changes,{})&.show]
m = changes.add_method_call_box(g,c::Source.new(ty),:item,args,false)
changes.reinstall(g)
g.run_all
p [:escape,changes.diagnostics.map(&:msg)]
s.node = signature
d.node = method
a.node = renamed
p [:declaration,s.node.class,s.mid,s.cpath,s.singleton,s.overloading,s.method_types.size,s.ret&.show]
p [:definition,d.node.class,d.mid,d.cpath,d.singleton,d.f_args.req_positionals.size,d.ret.show]
p [:alias,a.node.class,a.old_mid,a.new_mid,a.cpath,a.singleton,a.ret.show]
p [:call,m.recv.show,m.mid,m.ret.show]
fresh = c::ChangeSet.new(call,c::Box.new(call))
subst = c::Type.default_param_map(g,ty)
out = c::Vertex.new(call)
p [:accepts,s.match_arguments?(g,fresh,subst,args,s.method_types.first)]
s.resolve_overload(fresh,g,s.method_types.first,call,subst,args,out,false) { [] }
s.resolve_overloads(fresh,g,call,subst,args,out) { [] }
p [:arguments,d.pass_arguments(fresh,g,args)]
d.call(fresh,g,args,out)
m.resolve(g,fresh) { |me,receiver,mid,orig| p [:resolve,me.exist?,receiver.show,mid,orig.show] }
m.resolve_included_modules(g,fresh,{},ty,:item) { |me| p [:included,me.exist?] }
m.resolve_prepended_modules(g,fresh,{},ty,:item) { |me| p [:prepended,me.exist?] }
m.resolve_subclasses(g,fresh) { |me| p [:subclass,me.exist?] }
fresh.reinstall(g)
p [:result,out.show]
[d,a,m].each { |box| box.run0(g,box.changes); box.changes.reinstall(g); p [:refresh,box.class,box.ret.show] }
[a,d,s].each { |box| box.destroy(g);p [:removed,box.class,box.destroyed] }
