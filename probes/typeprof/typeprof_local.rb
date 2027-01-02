# targets: TypeProf::Core::LocalEnv#cref TypeProf::Core::LocalEnv#path TypeProf::Core::CRef#cpath TypeProf::Core::CRef#scope_level TypeProf::Core::CRef#mid TypeProf::Core::CRef#outer TypeProf::Core::CRef#get_self TypeProf::Core::LocalEnv#exist_var? TypeProf::Core::LocalEnv#locals TypeProf::Core::LocalEnv#break_vtx TypeProf::Core::LocalEnv#new_var TypeProf::Core::LocalEnv#set_var TypeProf::Core::LocalEnv#get_var TypeProf::Core::LocalEnv#get_break_vtx TypeProf::Core::LocalEnv#use_strict_const_scope TypeProf::Core::LocalEnv#strict_const_scope TypeProf::Core::LocalEnv#push_ivar_narrowing TypeProf::Core::LocalEnv#apply_ivar_narrowing TypeProf::Core::LocalEnv#pop_ivar_narrowing TypeProf::Core::Narrowing::NilConstraint#negate TypeProf::Core::Narrowing#and TypeProf::Core::Narrowing#map TypeProf::Core::Narrowing#or TypeProf::Core::Narrowing::IsAConstraint#arg TypeProf::Core::Narrowing::IsAConstraint#neg TypeProf::Core::Narrowing::IsAConstraint#negate TypeProf::Core::Narrowing::NilConstraint#neg TypeProf::Core::Narrowing::NilConstraint#inspect TypeProf::Core::Narrowing::IsAConstraint#inspect TypeProf::Core::Narrowing::Constraint#and TypeProf::Core::Narrowing::Constraint#or TypeProf::Core::Narrowing::AndConstraint#left TypeProf::Core::Narrowing::AndConstraint#right TypeProf::Core::Narrowing::AndConstraint#inspect TypeProf::Core::Narrowing::AndConstraint#negate TypeProf::Core::Narrowing::OrConstraint#inspect TypeProf::Core::Narrowing::AndConstraint#narrow TypeProf::Core::Narrowing::OrConstraint#left TypeProf::Core::Narrowing::OrConstraint#right TypeProf::Core::Narrowing::OrConstraint#negate TypeProf::Core::Narrowing::OrConstraint#narrow TypeProf::Core::Narrowing::NilConstraint#narrow TypeProf::Core::Narrowing::IsAConstraint#narrow
require "typeprof"
core = TypeProf::Core
g = core::GlobalEnv.new
root = core::AST.parse_rb("demo.rb","x = 1; x")
e = root.lenv
cref = e.cref
p [:scope,e.path,cref.cpath,cref.scope_level,cref.mid,cref.outer&.cpath,cref.get_self(g).show]
p [:before,e.exist_var?(:x),e.locals.keys,e.break_vtx]
e.new_var(:x,root)
e.set_var(:x,core::Source.new(g.str_type,g.nil_type))
value=e.get_var(:x)
p [:after,e.exist_var?(:x),value.show,e.get_break_vtx.show,e.break_vtx.show]
e.use_strict_const_scope { p [:inner,e.strict_const_scope] }
p [:outer,e.strict_const_scope]
nn = core::Narrowing::NilConstraint.new(true)
e.push_ivar_narrowing(:@x,nn)
p [:narrow,e.apply_ivar_narrowing(g,root,:@x,value).show]
e.pop_ivar_narrowing(:@x)
p [:pop,e.apply_ivar_narrowing(g,root,:@x,value).show]
left = core::Narrowing.new({x: nn})
right = core::Narrowing.new({x: nn.negate,y: nn})
p [:merge,left.and(right).map.keys,left.or(right).map.keys]
a = core::Narrowing::IsAConstraint.new(core::AST.parse_rb("demo.rb","String").body.stmts.first,false)
p [:argument,a.arg.class,a.neg,a.negate.neg,nn.neg,nn.inspect,a.inspect.include?("Constant")]
[ nn.and(nn.negate), nn.or(nn.negate) ].each do |c|
  p [:boolean,c.left.neg,c.right.neg,c.inspect,c.negate.inspect,c.narrow(g,root,value).show]
end
p [:inputs, nn.narrow(g,root,value).show, a.narrow(g,root,value).show]
