# targets: TypeProf::Core::ChangeSet#add_splat_box TypeProf::Core::ChangeSet#add_hash_splat_box TypeProf::Core::ChangeSet#add_masgn_box TypeProf::Core::ChangeSet#add_instance_type_box TypeProf::Core::ChangeSet#add_const_read_box TypeProf::Core::ChangeSet#add_gvar_read_box TypeProf::Core::ChangeSet#add_ivar_read_box TypeProf::Core::ChangeSet#add_cvar_read_box TypeProf::Core::ChangeSet#add_type_read_box TypeProf::Core::SplatBox#ary TypeProf::Core::SplatBox#idx TypeProf::Core::SplatBox#ret TypeProf::Core::HashSplatBox#hsh TypeProf::Core::HashSplatBox#unified_key TypeProf::Core::HashSplatBox#unified_val TypeProf::Core::HashSplatBox#ret TypeProf::Core::MAsgnBox#node TypeProf::Core::MAsgnBox#value TypeProf::Core::MAsgnBox#lefts TypeProf::Core::MAsgnBox#rest_elem TypeProf::Core::MAsgnBox#rights TypeProf::Core::MAsgnBox#ret TypeProf::Core::InstanceTypeBox#ret TypeProf::Core::TypeReadBox#node TypeProf::Core::TypeReadBox#rbs_type TypeProf::Core::TypeReadBox#ret TypeProf::Core::ConstReadBox#node TypeProf::Core::ConstReadBox#const_read TypeProf::Core::ConstReadBox#ret TypeProf::Core::GVarReadBox#node TypeProf::Core::GVarReadBox#const_read TypeProf::Core::GVarReadBox#ret TypeProf::Core::IVarReadBox#node TypeProf::Core::IVarReadBox#const_read TypeProf::Core::IVarReadBox#ret TypeProf::Core::CVarReadBox#node TypeProf::Core::CVarReadBox#const_read TypeProf::Core::CVarReadBox#ret TypeProf::Core::Box#changes TypeProf::Core::SplatBox#run0 TypeProf::Core::HashSplatBox#run0 TypeProf::Core::MAsgnBox#run0 TypeProf::Core::InstanceTypeBox#run0 TypeProf::Core::ConstReadBox#run0 TypeProf::Core::GVarReadBox#run0 TypeProf::Core::IVarReadBox#run0 TypeProf::Core::CVarReadBox#run0 TypeProf::Core::TypeReadBox#run0 TypeProf::Core::IVarReadBox#destroy TypeProf::Core::Box#destroyed TypeProf::Core::CVarReadBox#destroy TypeProf::Core::MAsgnBox#destroy TypeProf::Core::Box#run0 TypeProf::Core::Box#reuse TypeProf::Core::Box#inspect TypeProf::Core::Box#to_s TypeProf::Core::Box#node TypeProf::Core::Box#on_type_added TypeProf::Core::Box#on_type_removed TypeProf::Core::GlobalEnv#add_run TypeProf::Core::Box#destroy TypeProf::Core::Box#run
require "typeprof"
c = TypeProf::Core
g = c::GlobalEnv.new
root = c::AST.parse_rb("demo.rb","A = 1; A")
root.define(g)
g.define_all
root.install(g)
node = root.body.stmts.last
changes = c::ChangeSet.new(node,nil)
v = -> { c::Vertex.new(node) }
int = c::Source.new(g.int_type)
str = c::Source.new(g.str_type)
ary = c::Source.new(c::Type::Array.new(g,[int,str,int],g.gen_ary_type(str)))
hash = c::Source.new(g.gen_hash_type(str,int))
cls = c::Source.new(c::Type::Singleton.new(g,g.mod_str))
arr = changes.add_splat_box(g,ary,0)
hsh = changes.add_hash_splat_box(g,hash,v.call,v.call)
multi = changes.add_masgn_box(g,ary,[v.call],v.call,[v.call])
instance = changes.add_instance_type_box(g,cls)
ref = changes.add_const_read_box(g,node.static_ret)
gv = changes.add_gvar_read_box(g,:$a)
iv = changes.add_ivar_read_box(g,[],false,:@item)
cv = changes.add_cvar_read_box(g,[],:@@n)
sig = c::AST.parse_rbs("demo.rbs","type element = bool").first.type
ty = changes.add_type_read_box(g,sig)
changes.reinstall(g)
g.run_all
p [:array,arr.ary.show,arr.idx,arr.ret.show]
p [:hash,hsh.hsh.show,hsh.unified_key.show,hsh.unified_val.show,hsh.ret.show]
p [:destructure,multi.node.class,multi.value.show,multi.lefts.map(&:show),multi.rest_elem.show,multi.rights.map(&:show),multi.ret&.show]
p [:instance,instance.ret.show]
p [:signature,ty.node.class,ty.rbs_type.class,ty.ret.show]
[ref,gv,iv,cv].each { |box| p [:read,box.class,box.node.class,box.const_read&.name,box.ret.show] }
[arr,hsh,multi,instance,ref,gv,iv,cv,ty].each do |box|
  box.run0(g,box.changes)
  box.changes.reinstall(g)
  p [:rerun,box.class,box.ret&.show]
end
[iv,cv,multi].each { |box| box.destroy(g); p [:destroyed,box.class,box.destroyed] }
abstract = c::Box.new(node)
begin
  abstract.run0(g,abstract.changes)
rescue NotImplementedError => e
  p [:abstract,e.class]
end
abstract.reuse(root)
p [:identity,abstract.inspect,abstract.to_s,abstract.node.class]
abstract.on_type_added(g,str,[g.str_type])
abstract.on_type_removed(g,str,[g.str_type])
g.add_run(abstract)
abstract.destroy(g)
abstract.run(g)
g.run_all
p [:removed,abstract.destroyed]
