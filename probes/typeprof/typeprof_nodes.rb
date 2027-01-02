# targets: TypeProf::Core::AST::DefNode#define TypeProf::Core::AST::DefNode#install TypeProf::Core::AST::Node#each_subnode TypeProf::Core::AST::Node#get_vertexes TypeProf::Core::AST::Node#boxes TypeProf::Core::AST::Node#pretty_print_instance_variables TypeProf::Core::AST::Node#add_diagnostic TypeProf::Core::AST::Node#each_diagnostic TypeProf::Core::AST::Node#remove_diagnostic TypeProf::Core::AST::StatementsNode#diff TypeProf::Core::AST::Node#install_copy TypeProf::Core::AST::Node#uninstall TypeProf::Core::AST::DummySymbolNode#lenv TypeProf::Core::AST::DummySymbolNode#prev_node TypeProf::Core::AST::DummySymbolNode#ret TypeProf::Core::AST::DummySymbolNode#boxes TypeProf::Core::AST::LiteralNode#install0
require "typeprof"
require "pp"
c = TypeProf::Core
ast = c::AST
g = c::GlobalEnv.new
source = "def item(n); n; end"
root = ast.parse_rb("demo.rb",source)
method = root.body.stmts.first
method.define(g)
g.define_all
method.install(g)
g.run_all
child = []
method.each_subnode { |n| child << n.class }
vertices = []
method.get_vertexes(vertices)
method.boxes(:mdef) { |box| p [:declaration,box.show(false)] }
p [:children,child,vertices.size,method.pretty_print_instance_variables.sort]
diag = TypeProf::Diagnostic.new(method,:code_range,"demo")
method.add_diagnostic(diag)
method.each_diagnostic(g) { |d| p [:diagnostic,d.msg] }
method.remove_diagnostic(diag)
new_root = ast.parse_rb("demo.rb",source)
new_root.body.diff(root.body)
copy = new_root.body.stmts.first
copy.define_copy(g)
copy.install_copy(g)
p [:reused,copy.ret.equal?(method.ret),copy.diagnostics.size]
copy.uninstall(g)
symbol = ast::DummySymbolNode.new(:n,method.code_range,method.ret)
p [:symbol,symbol.lenv,symbol.prev_node,symbol.ret.show,symbol.boxes(:mdef)]
lit = ast::LiteralNode.new(Prism.parse("1").value.statements.body.first,root.lenv,1)
p [:literal,lit.attrs,lit.lit]
begin
  p [:install,lit.install0(g)]
rescue RuntimeError => e
  p [:install,e.message]
end
