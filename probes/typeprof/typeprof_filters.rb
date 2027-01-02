# targets: TypeProf::Core::NilFilter#allow_nil TypeProf::Core::NilFilter#filter TypeProf::Core::BotFilter#prev_vtx TypeProf::Core::BotFilter#base_vtx TypeProf::Core::BotFilter#types TypeProf::Core::BotFilter#filter TypeProf::Core::NilFilter#on_type_added TypeProf::Core::NilFilter#next_vtx TypeProf::Core::Filter#destroyed TypeProf::Core::NilFilter#to_s TypeProf::Core::NilFilter#on_type_removed TypeProf::Core::IsAFilter#on_type_added TypeProf::Core::IsAFilter#next_vtx TypeProf::Core::IsAFilter#to_s TypeProf::Core::IsAFilter#on_type_removed TypeProf::Core::BotFilter#on_type_added TypeProf::Core::BotFilter#next_vtx TypeProf::Core::BotFilter#to_s TypeProf::Core::BotFilter#on_type_removed TypeProf::Core::IsAFilter#run
require "typeprof"
core = TypeProf::Core
g = core::GlobalEnv.new
node = core::AST.parse_rb("demo.rb","class Demo; end; Demo")
node.define(g)
g.define_all
ref = node.body.stmts.last.static_ret
input = core::Vertex.new(node)
base = core::Vertex.new(:base)
nil_filter = core::NilFilter.new(g,node,input,false)
isa_filter = core::IsAFilter.new(g,node,input,false,ref)
bot_filter = core::BotFilter.new(g,node,input,base)
demo = core::Type::Instance.new(g,g.resolve_cpath([:Demo]),[])
types = [g.nil_type,g.str_type,demo]
p [:reject_nil,nil_filter.allow_nil,nil_filter.filter(types,g.nil_type).map(&:show)]
p [:base,bot_filter.prev_vtx.show,bot_filter.base_vtx.show,bot_filter.types.size]
begin
  p [:filter,bot_filter.filter(types).map(&:show)]
rescue NameError => e
  p [:filter,e.class,e.name]
end
[nil_filter,isa_filter,bot_filter].each do |filter|
  filter.on_type_added(g,input,types)
  p [:add,filter.class,filter.next_vtx.show,filter.destroyed,filter.to_s]
  filter.on_type_removed(g,input,types)
  p [:remove,filter.next_vtx.show]
end
isa_filter.run(g)
p [:refresh,isa_filter.next_vtx.show]
