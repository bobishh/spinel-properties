# targets: TypeProf::Core::FormalArguments#req_positionals TypeProf::Core::FormalArguments#opt_positionals TypeProf::Core::FormalArguments#rest_positionals TypeProf::Core::FormalArguments#post_positionals TypeProf::Core::FormalArguments#req_keywords TypeProf::Core::FormalArguments#opt_keywords TypeProf::Core::FormalArguments#rest_keywords TypeProf::Core::FormalArguments#block TypeProf::Core::ActualArguments#new_vertexes TypeProf::Core::ActualArguments#positionals TypeProf::Core::ActualArguments#splat_flags TypeProf::Core::ActualArguments#keywords TypeProf::Core::ActualArguments#block TypeProf::Core::ActualArguments#get_rest_args TypeProf::Core::ActualArguments#get_keyword_arg TypeProf::Core::RecordBlock#node TypeProf::Core::RecordBlock#used TypeProf::Core::RecordBlock#accept_args TypeProf::Core::RecordBlock#add_ret TypeProf::Core::Block#accept_args TypeProf::Core::RecordBlock#ret TypeProf::Core::Block#add_ret TypeProf::Core::ChangeSet#reinstall TypeProf::Core::RecordBlock#f_args TypeProf::Core::RecordBlock#get_f_arg TypeProf::Core::Block#node TypeProf::Core::Block#f_args TypeProf::Core::Block#next_boxes TypeProf::Core::ChangeSet#node TypeProf::Core::ChangeSet#target TypeProf::Core::ChangeSet#edges TypeProf::Core::ChangeSet#boxes TypeProf::Core::ChangeSet#diagnostics
require "typeprof"
core = TypeProf::Core
g = core::GlobalEnv.new
node = core::AST.parse_rb("demo.rb","map { |x| x }").body.stmts.first
str = core::Source.new(g.str_type)
int = core::Source.new(g.int_type)
ary = core::Source.new(g.gen_ary_type(int))
kw = core::Source.new(core::Type::Hash.new(g,{n: int},g.gen_hash_type(core::Source.new(g.symbol_type),str)))
receiver = core::Vertex.new(node)
changes = core::ChangeSet.new(node,receiver)
formal = core::FormalArguments.new([int],[str],ary,[],{n: int},{},kw,nil)
p [:formal,formal.req_positionals.map(&:show),formal.opt_positionals.map(&:show),formal.rest_positionals.show,formal.post_positionals]
p [:keys,formal.req_keywords.keys,formal.opt_keywords.keys,formal.rest_keywords.show,formal.block]
actual = core::ActualArguments.new([str,ary],[false,true],kw,nil)
copy = actual.new_vertexes(g,node)
p [:actual,copy.positionals.map(&:show), copy.splat_flags,copy.keywords.show,copy.block]
rest = actual.get_rest_args(g,changes,0,2)
key = actual.get_keyword_arg(g,changes,:n)
other = actual.get_keyword_arg(g,changes,:q)
record = core::RecordBlock.new(node)
p [:before,record.node.class,record.used]
record.accept_args(g,changes,[str,int])
record.add_ret(g,changes,int)
block = core::Block.new(node,ary,[receiver],[])
block.accept_args(g,changes,[str])
block.add_ret(g,changes,record.ret)
changes.reinstall(g)
p [:values,rest.map(&:show),key.show,other.show]
p [:after,record.used,record.f_args.map(&:show),record.get_f_arg(1).show,record.ret.show]
p [:block, block.node.class,block.f_args.map(&:show),block.next_boxes]
p [:dependencies,changes.node.class,changes.target.show,changes.edges.size,changes.boxes.size,changes.diagnostics.size]
changes.reinstall(g)
p [:pruned,receiver.show,record.ret.show,changes.edges.size]
