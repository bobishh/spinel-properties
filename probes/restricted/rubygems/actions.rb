# targets: Gem::Molinillo::DependencyGraph::Tag#tag Gem::Molinillo::DependencyGraph::AddVertex#name Gem::Molinillo::DependencyGraph::AddVertex#payload Gem::Molinillo::DependencyGraph::AddVertex#root Gem::Molinillo::DependencyGraph::AddEdgeNoCircular#origin Gem::Molinillo::DependencyGraph::AddEdgeNoCircular#destination Gem::Molinillo::DependencyGraph::AddEdgeNoCircular#requirement Gem::Molinillo::DependencyGraph::DeleteEdge#origin_name Gem::Molinillo::DependencyGraph::DeleteEdge#destination_name Gem::Molinillo::DependencyGraph::DeleteEdge#requirement Gem::Molinillo::DependencyGraph::SetPayload#name Gem::Molinillo::DependencyGraph::SetPayload#payload Gem::Molinillo::DependencyGraph::DetachVertexNamed#name Gem::Molinillo::DependencyGraph::Action#next= Gem::Molinillo::DependencyGraph::Action#previous= Gem::Molinillo::DependencyGraph::Action#next Gem::Molinillo::DependencyGraph::AddVertex.action_name Gem::Molinillo::DependencyGraph::Action#previous Gem::Molinillo::DependencyGraph::Tag.action_name Gem::Molinillo::DependencyGraph::Tag#up Gem::Molinillo::DependencyGraph#vertices Gem::Molinillo::DependencyGraph::AddVertex#up Gem::Molinillo::DependencyGraph::AddEdgeNoCircular#up Gem::Molinillo::DependencyGraph::AddEdgeNoCircular.action_name Gem::Molinillo::DependencyGraph::AddEdgeNoCircular#make_edge Gem::Molinillo::DependencyGraph::Edge#requirement Gem::Molinillo::DependencyGraph::SetPayload#up Gem::Molinillo::DependencyGraph::SetPayload.action_name Gem::Molinillo::DependencyGraph::DeleteEdge#up Gem::Molinillo::DependencyGraph::DeleteEdge.action_name Gem::Molinillo::DependencyGraph::DeleteEdge#make_edge Gem::Molinillo::DependencyGraph::DetachVertexNamed#up Gem::Molinillo::DependencyGraph::DetachVertexNamed.action_name Gem::Molinillo::DependencyGraph::DetachVertexNamed#down Gem::Molinillo::DependencyGraph::DeleteEdge#down Gem::Molinillo::DependencyGraph::SetPayload#down Gem::Molinillo::DependencyGraph::AddEdgeNoCircular#down Gem::Molinillo::DependencyGraph::AddVertex#down Gem::Molinillo::DependencyGraph::Tag#down
require "rubygems"
require "rubygems/vendored_molinillo"
d = Gem::Molinillo::DependencyGraph
g = d.new
tag = d::Tag.new(:begin)
root = d::AddVertex.new("root",1,true)
leaf = d::AddVertex.new("leaf",2,false)
add = d::AddEdgeNoCircular.new("root","leaf",">=2")
remove = d::DeleteEdge.new("root","leaf",">=2")
update = d::SetPayload.new("leaf",3)
detach = d::DetachVertexNamed.new("leaf")
p tag.tag,root.name,root.payload,root.root,add.origin,add.destination,add.requirement
p remove.origin_name,remove.destination_name,remove.requirement,update.name,update.payload,detach.name
tag.next = root
root.previous = tag
p tag.next.class.action_name,root.previous.class.action_name
actions = [tag,root,leaf,add,update,remove,detach]
actions.each do |action|
  action.up(g)
  p action.class.action_name,g.vertices.keys
  p action.make_edge(g).requirement if action.respond_to?(:make_edge)
end
actions.reverse_each do |action|
  action.down(g)
  p g.vertices.keys
end
