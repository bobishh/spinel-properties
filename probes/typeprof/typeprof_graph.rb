# targets: TypeProf::Core::GlobalEnv#true_type TypeProf::Core::GlobalEnv#false_type TypeProf::Core::GlobalEnv#nil_type TypeProf::Core::GlobalEnv#str_type TypeProf::Core::Source#new_vertex TypeProf::Core::Vertex#new_vertex TypeProf::Core::Source#to_s TypeProf::Core::Source#inspect TypeProf::Core::Vertex#to_s TypeProf::Core::Vertex#inspect TypeProf::Core::Vertex#next_vtxs TypeProf::Core::BasicVertex#types TypeProf::Core::Vertex#types TypeProf::Core::BasicVertex#show TypeProf::Core::Source#add_edge TypeProf::Core::BasicVertex#each_type TypeProf::Core::Type::Instance#show TypeProf::Core::Source#remove_edge TypeProf::Core::Vertex#remove_edge TypeProf::Core::Vertex#add_edge TypeProf::Core::Source#show TypeProf::Core::Vertex#on_type_added TypeProf::Core::Vertex#on_type_removed TypeProf::Core::Source#on_type_added TypeProf::Core::Source#on_type_removed TypeProf::Core::BasicVertex#new_vertex
require "typeprof"
core = TypeProf::Core
g = core::GlobalEnv.new
a = core::Source.new(g.true_type,g.false_type,g.nil_type)
b = core::Source.new(g.true_type,g.str_type)
shared = a.new_vertex(g,:shared)
dest = shared.new_vertex(g,:dest)
p [:nodes, a.to_s, b.inspect, shared.to_s, dest.inspect, shared.next_vtxs.size]
p [:origin, a.types.size, shared.types.size, dest.show]
b.add_edge(g, shared)
list = []
dest.each_type { |type| list << type.show }
p [:push, dest.show, list]
a.remove_edge(g, shared)
p [:pull, shared.show, dest.show]
shared.remove_edge(g,dest)
p [:detached, dest.show]
shared.add_edge(g,dest)
p [:reattach, dest.show, b.show]
shared.on_type_added(g,a,[g.nil_type])
p [:optional, dest.show]
shared.on_type_removed(g,a,[g.nil_type])
p [:remove, dest.show]
a.on_type_added(g,b,[g.str_type])
a.on_type_removed(g,b,[g.str_type])
p [:stable, a.show]
begin
  core::BasicVertex.new({}).new_vertex(g,:abstract)
rescue NotImplementedError => e
  p [:abstract, e.class]
end
