# targets: Gem::Molinillo::DependencyGraph#add_vertex Gem::Molinillo::DependencyGraph#add_child_vertex Gem::Molinillo::DependencyGraph#add_edge Gem::Molinillo::DependencyGraph#root_vertex_named Gem::Molinillo::DependencyGraph::Vertex#name Gem::Molinillo::DependencyGraph#vertex_named Gem::Molinillo::DependencyGraph#inspect Gem::Molinillo::DependencyGraph#to_dot Gem::Molinillo::DependencyGraph#== Gem::Molinillo::DependencyGraph::Vertex#== Gem::Molinillo::DependencyGraph::Vertex#eql? Gem::Molinillo::DependencyGraph::Vertex#shallow_eql? Gem::Molinillo::DependencyGraph::Vertex#hash Gem::Molinillo::DependencyGraph::Vertex#inspect Gem::Molinillo::DependencyGraph::Vertex#root Gem::Molinillo::DependencyGraph::Vertex#root? Gem::Molinillo::DependencyGraph::Vertex#explicit_requirements Gem::Molinillo::DependencyGraph::Vertex#successors Gem::Molinillo::DependencyGraph::Vertex#recursive_successors Gem::Molinillo::DependencyGraph::Vertex#requirements Gem::Molinillo::DependencyGraph::Vertex#incoming_edges Gem::Molinillo::DependencyGraph::Vertex#outgoing_edges Gem::Molinillo::DependencyGraph::Vertex#predecessors Gem::Molinillo::DependencyGraph::Vertex#recursive_predecessors Gem::Molinillo::DependencyGraph::Vertex#path_to? Gem::Molinillo::DependencyGraph::Vertex#ancestor? Gem::Molinillo::DependencyGraph::Vertex#descendent? Gem::Molinillo::DependencyGraph::Vertex#is_reachable_from? Gem::Molinillo::DependencyGraph::Vertex#incoming_edges= Gem::Molinillo::DependencyGraph::Vertex#outgoing_edges= Gem::Molinillo::DependencyGraph::Vertex#name= Gem::Molinillo::DependencyGraph::Vertex#payload= Gem::Molinillo::DependencyGraph::Vertex#root= Gem::Molinillo::DependencyGraph::Edge.members Gem::Molinillo::DependencyGraph::Edge.inspect Gem::Molinillo::DependencyGraph::Edge.keyword_init? Gem::Molinillo::DependencyGraph::Edge.new Gem::Molinillo::DependencyGraph::Edge#origin= Gem::Molinillo::DependencyGraph::Edge#destination= Gem::Molinillo::DependencyGraph::Edge#requirement= Gem::Molinillo::DependencyGraph::Edge#origin Gem::Molinillo::DependencyGraph::Edge#destination Gem::Molinillo::DependencyGraph::Edge.[] Gem::Molinillo::DependencyGraph#each Gem::Molinillo::DependencyGraph#tsort_each_node Gem::Molinillo::DependencyGraph#tsort_each_child Gem::Molinillo::DependencyGraph.tsort Gem::TSort#tsort Gem::TSort#strongly_connected_components Gem::TSort#tsort_each Gem::TSort#each_strongly_connected_component Gem::TSort#each_strongly_connected_component_from Gem::TSort.tsort Gem::TSort.strongly_connected_components Gem::TSort.tsort_each Gem::TSort.each_strongly_connected_component Gem::TSort.each_strongly_connected_component_from Gem::Molinillo::DependencyGraph#tag Gem::Molinillo::DependencyGraph#set_payload Gem::Molinillo::DependencyGraph#delete_edge Gem::Molinillo::DependencyGraph::Vertex#payload Gem::Molinillo::DependencyGraph#detach_vertex_named Gem::Molinillo::DependencyGraph#rewind_to Gem::Molinillo::DependencyGraph#log Gem::Molinillo::DependencyGraph::Log#tag Gem::Molinillo::DependencyGraph::Log#add_vertex Gem::Molinillo::DependencyGraph::Log#add_edge_no_circular Gem::Molinillo::DependencyGraph::Log#set_payload Gem::Molinillo::DependencyGraph::Log#delete_edge Gem::Molinillo::DependencyGraph::Log#detach_vertex_named Gem::Molinillo::DependencyGraph::Log#each Gem::Molinillo::DependencyGraph::Log#reverse_each Gem::Molinillo::DependencyGraph::Log#pop! Gem::Molinillo::DependencyGraph::Log#rewind_to
require "rubygems"
require "rubygems/vendored_molinillo"
require "set"
d = Gem::Molinillo::DependencyGraph
g = d.new
a = g.add_vertex("root",1,true)
b = g.add_child_vertex("mid",2,["root"],">=2")
c = g.add_vertex("leaf",3)
edge = g.add_edge(b,c,"=3")
p g.vertices.keys,g.root_vertex_named("root").name,g.vertex_named("missing"),g.inspect,g.to_dot
p !!(g == g.dup),a == b,a.eql?(a.dup),a.shallow_eql?(a.dup),a.hash == a.dup.hash
p a.inspect,a.root,a.root?,a.explicit_requirements,a.successors.map(&:name),a.recursive_successors.map(&:name)
p b.requirements,b.incoming_edges.size,b.outgoing_edges.size,c.predecessors.map(&:name),c.recursive_predecessors.map(&:name)
p a.path_to?(c),c.ancestor?(a),a.descendent?(c),c.is_reachable_from?(a),c.path_to?(a)
copy = b.dup
copy.incoming_edges = []
copy.outgoing_edges = []
copy.name = "other"
copy.payload = 4
copy.root = true
p copy.inspect,copy.root?
p d::Edge.members,d::Edge.inspect,d::Edge.keyword_init?
alt = d::Edge.new
alt.origin = a
alt.destination = b
alt.requirement = ">=2"
p alt.origin.name,alt.destination.name,alt.requirement,alt == d::Edge[a,b,">=2"]
g.each { |v| p v.name }
g.tsort_each_node { |v| p v.name }
g.tsort_each_child(a) { |v| p v.name }
begin
  d.tsort([a,b,c]) # outcome ArgumentError
rescue ArgumentError => ex
  raise unless ex.message.include?("given 0, expected 1")
  p ex.message
end
p g.tsort.map(&:name),g.strongly_connected_components.map(&:size)
g.tsort_each { |v| p v.name }
g.each_strongly_connected_component { |nodes| p nodes.map(&:name) }
g.each_strongly_connected_component_from(b) { |nodes| p nodes.map(&:name) }
nodes = g.method(:tsort_each_node)
children = g.method(:tsort_each_child)
p Gem::TSort.tsort(nodes,children).map(&:name),Gem::TSort.strongly_connected_components(nodes,children).map(&:size)
Gem::TSort.tsort_each(nodes,children) { |v| p v.name }
Gem::TSort.each_strongly_connected_component(nodes,children) { |vs| p vs.map(&:name) }
Gem::TSort.each_strongly_connected_component_from(b,children) { |vs| p vs.map(&:name) }
g.tag(:ready)
g.set_payload("leaf",5)
g.delete_edge(edge)
p c.payload,c.predecessors.size
g.detach_vertex_named("leaf")
g.rewind_to(:ready)
p c.payload,c.predecessors.size
log = g.log
log.tag(g,:more)
log.add_vertex(g,"extra",8,false)
log.add_edge_no_circular(g,"root","extra",">1")
log.set_payload(g,"extra",9)
log.delete_edge(g,"root","extra",">1")
log.detach_vertex_named(g,"extra")
log.each { |act| p act.class.action_name }
log.reverse_each { |act| p act.class.action_name }
p log.pop!(g).class.action_name
log.rewind_to(g,:more)
p g.vertices.keys
