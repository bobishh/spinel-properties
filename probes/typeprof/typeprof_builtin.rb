# targets: TypeProf::Core::Builtin#array_aref TypeProf::Core::Builtin#array_aset TypeProf::Core::Builtin#array_push TypeProf::Core::Builtin#class_new TypeProf::Core::Builtin#deploy TypeProf::Core::Builtin#hash_aref TypeProf::Core::Builtin#hash_aset TypeProf::Core::Builtin#object_class TypeProf::Core::Builtin#proc_call TypeProf::Core::GlobalEnv#load_core_rbs
require "typeprof"
c = TypeProf::Core
g = c::GlobalEnv.new
g.load_core_rbs(RBS::Environment.from_loader(RBS::EnvironmentLoader.new).declarations)
b = c::Builtin.new(g)
b.deploy
ary,hash = c::AST.parse_rb("demo.rb","items[0]; values[:id]").body.stmts
changes = c::ChangeSet.new(ary,nil)
int = c::Source.new(g.int_type)
str = c::Source.new(g.str_type)
symbol = c::Source.new(g.symbol_type)
array_type = c::Type::Array.new(g,[int.new_vertex(g,ary)],g.gen_ary_type(int.new_vertex(g,ary)))
hash_type = c::Type::Hash.new(g,{id: int.new_vertex(g,hash)},g.gen_hash_type(symbol,str.new_vertex(g,hash)))
cls = c::Type::Singleton.new(g,g.resolve_cpath([:Box]))
pr = c::Type::Proc.new(g,c::RecordBlock.new(ary))
args = ->(*values) { c::ActualArguments.new(values,[false]*values.size,nil,nil) }
r = Array.new(8) { c::Vertex.new(ary) }
p [:array,b.array_aref(changes,ary,array_type,args.call(int),r[0]),b.array_aset(changes,ary,array_type,args.call(int,str),r[1]),b.array_push(changes,ary,array_type,args.call(str),r[2])]
p [:hash,b.hash_aref(changes,hash,hash_type,args.call(symbol),r[3]),b.hash_aset(changes,hash,hash_type,args.call(symbol,str),r[4])]
p [:other,b.class_new(changes,ary,cls,args.call,r[5]),b.object_class(changes,ary,array_type,args.call,r[6]),b.proc_call(changes,ary,pr,args.call(str),r[7])]
p [:reject,b.array_aref(changes,ary,array_type,args.call,r[0]),b.proc_call(changes,ary,g.str_type,args.call,r[7])]
changes.reinstall(g)
p [:types,r.map(&:show),pr.block.f_args.map(&:show)]
