# targets: TypeProf::Core::GlobalEnv#cls_type TypeProf::Core::GlobalEnv#mod_type TypeProf::Core::GlobalEnv#obj_type TypeProf::Core::GlobalEnv#int_type TypeProf::Core::GlobalEnv#float_type TypeProf::Core::GlobalEnv#rational_type TypeProf::Core::GlobalEnv#complex_type TypeProf::Core::GlobalEnv#proc_type TypeProf::Core::GlobalEnv#symbol_type TypeProf::Core::GlobalEnv#set_type TypeProf::Core::GlobalEnv#regexp_type TypeProf::Core::GlobalEnv#mod_class TypeProf::Core::GlobalEnv#mod_object TypeProf::Core::GlobalEnv#mod_ary TypeProf::Core::GlobalEnv#mod_hash TypeProf::Core::GlobalEnv#mod_str TypeProf::Core::GlobalEnv#mod_range TypeProf::Core::ModuleEntity#show_cpath TypeProf::Core::GlobalEnv#gen_hash_type TypeProf::Core::Type::Instance#mod TypeProf::Core::ModuleEntity#cpath TypeProf::Core::Type::Instance#args TypeProf::Core::GlobalEnv#gen_range_type TypeProf::Core::GlobalEnv#gen_ary_type TypeProf::Core::Type.new TypeProf::Core::Type::Array#elems TypeProf::Core::Type::Array#get_elem TypeProf::Core::Type::Array#splat_assign TypeProf::Core::Type::Hash#get_key TypeProf::Core::Type::Hash#get_value TypeProf::Core::Type::Record#fields TypeProf::Core::Type::Record#get_value TypeProf::Core::Type::Symbol#sym TypeProf::Core::Type::Var#name TypeProf::Core::Type::Var#vtx TypeProf::Core::Type::Proc#block TypeProf::Core::Type::Singleton#mod TypeProf::Core::Type::Singleton#get_instance_type TypeProf::Core::Type::Array#show TypeProf::Core::Type::Array#base_type TypeProf::Core::Type::Hash#show TypeProf::Core::Type::Hash#base_type TypeProf::Core::Type::Record#show TypeProf::Core::Type::Record#base_type TypeProf::Core::Type::Symbol#show TypeProf::Core::Type::Symbol#base_type TypeProf::Core::Type::Var#show TypeProf::Core::Type::Var#base_type TypeProf::Core::Type::Proc#show TypeProf::Core::Type::Proc#base_type TypeProf::Core::Type::Singleton#show TypeProf::Core::Type::Singleton#base_type TypeProf::Core::Type::Instance#base_type TypeProf::Core::Type::Bot#show TypeProf::Core::Type::Bot#base_type TypeProf::Core::GlobalEnv#type_table TypeProf::Core::Type.default_param_map TypeProf::Core::Type.strip_parens TypeProf::Core::Type.strip_array TypeProf::Core::Type.extract_hash_value_type
require "typeprof"
core = TypeProf::Core
g = core::GlobalEnv.new
ty = core::Type
p [:types, [g.cls_type,g.mod_type,g.obj_type,g.nil_type,g.true_type,g.false_type,g.str_type,g.int_type,g.float_type,g.rational_type,g.complex_type,g.proc_type,g.symbol_type,g.set_type,g.regexp_type].map { |t| t.show }]
p [:modules, [g.mod_class,g.mod_object,g.mod_ary,g.mod_hash,g.mod_str,g.mod_range].map { |m| m.show_cpath }]
str = core::Source.new(g.str_type)
num = core::Source.new(g.int_type)
either = core::Source.new(g.int_type,g.str_type)
base = g.gen_hash_type(str,either)
p [:collections, base.mod.cpath, base.args.map(&:show), g.gen_range_type(num).show]
ary = ty::Array.new(g,[str,num,either],g.gen_ary_type(either))
p [:tuple, ary.elems.size, ary.get_elem(g).show, ary.get_elem(g,-1).show, ary.get_elem(g,3).show]
edges = ary.splat_assign(g,[core::Vertex.new(:left)],core::Vertex.new(:middle),[core::Vertex.new(:right)])
p [:splat, edges.map { |src, dest| [src.show,dest.show] }]
hash = ty::Hash.new(g, {id: num}, base)
row = ty::Record.new(g, {name: str, id: num}, base)
p [:hash, hash.get_key.show, hash.get_value(:id).show, hash.get_value(:absent).show]
p [:record, row.fields.keys, row.get_value(:name).show, row.get_value(:absent), row.get_value.show]
symbol = ty::Symbol.new(g,:x)
var = ty::Var.new(g,:A,either)
block = ty::Proc.new(g,core::RecordBlock.new(core::AST.parse_rb("demo.rb","1")))
cls = ty::Singleton.new(g,g.mod_str)
p [:parameters, symbol.sym, var.name, var.vtx.show, block.block.class, cls.mod.cpath, cls.get_instance_type(g).show]
[ary,hash,row,symbol,var,block,cls,g.str_type,ty::Bot.new(g)].each do |type|
  p [:base, type.show, type.base_type(g).show]
end
p [:interned, ty::Symbol.new(g,:x).equal?(symbol), g.type_table.size]
p [:subst, ty.default_param_map(g,cls).transform_values(&:show)]
["()", "Array[String]", "(String | nil)", "Hash[String, Symbol]", "Hash[A, B] | Hash[C, D]"].each do |input|
  p [:extract, input, ty.strip_parens(input), ty.strip_array(input), ty.extract_hash_value_type(input)]
end
