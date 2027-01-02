# targets: TypeProf::Core::AST.is_a_class TypeProf::Core::AST.with_narrowing TypeProf::Core::AST.parse_cpath TypeProf::Core::AST.create_node TypeProf::Core::AST.create_target_node TypeProf::Core::AST.create_pattern_node TypeProf::Core::AST.parse_return_arguments TypeProf::Core::AST.create_part_node TypeProf::Core::AST.get_rbs_comment_before TypeProf::Core::AST.parse_params TypeProf::Core::AST.resolve_rbs_name TypeProf::Core::AST.create_rbs_decl TypeProf::Core::AST.create_rbs_member TypeProf::Core::AST.create_rbs_func_type TypeProf::Core::AST.create_rbs_type
require "typeprof"
c = TypeProf::Core
ast = c::AST
g = c::GlobalEnv.new
root = ast.parse_rb("demo.rb","x = nil; x.is_a?(String)")
root.define(g)
g.define_all
env = root.lenv
env.set_var(:x,c::Source.new(g.str_type,g.nil_type))
p [:test,ast.is_a_class(root.body.stmts.last)&.first]
narrowing = c::Narrowing.new({x: c::Narrowing::NilConstraint.new(false)})
ast.with_narrowing(g,root,env,narrowing) { p [:within,env.get_var(:x).show] }
p [:restored,env.get_var(:x).show]
raw = Prism.parse("Foo::Bar; x, y = 1, 2; x in [1,2]; return 1,2").value.statements.body
p [:constant, ast.parse_cpath(raw[0],env.cref),ast.create_node(raw.first,env).class]
p [:target,ast.create_target_node(raw[1].lefts.first,env).class]
p [:pattern,ast.create_pattern_node(raw[2].pattern,env).class]
p [:return,ast.parse_return_arguments(raw.last,env,root.code_range).class]
part = Prism.parse('"hi #{x}"').value.statements.body.first.parts.last
p [:interpolation,ast.create_part_node(part,env).class]
result = Prism.parse("#: (Integer) -> String\ndef show(n); n; end")
raw_def = result.value.statements.body.first
Fiber[:comments] = result.comments
p [:annotation,ast.get_rbs_comment_before(raw_def,env).class]
p [:parameters,ast.parse_params(raw_def.locals,raw_def.parameters,env).keys]
_,_,declarations = RBS::Parser.parse_signature("class Box\n def read: (Integer) -> String\nend")
klass = declarations.first
member = klass.members.first
sig = member.overloads.first.method_type
p [:rbs,ast.resolve_rbs_name(klass.name,env),ast.create_rbs_decl(klass,env).class,ast.create_rbs_member(member,env).class]
p [:method,ast.create_rbs_func_type(sig,sig.type_params,sig.block,env).class,ast.create_rbs_type(sig.type.return_type,env).class]
