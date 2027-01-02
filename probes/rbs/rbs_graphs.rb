# targets: RBS::AncestorGraph#ancestor_builder RBS::AncestorGraph#build RBS::AncestorGraph#build_ancestors RBS::AncestorGraph#children RBS::AncestorGraph#each_ancestor RBS::AncestorGraph#each_child RBS::AncestorGraph#each_descendant RBS::AncestorGraph#each_parent RBS::AncestorGraph#env RBS::AncestorGraph#parents RBS::AncestorGraph#register RBS::AncestorGraph::InstanceNode#type_name RBS::AncestorGraph::InstanceNode#type_name= RBS::AncestorGraph::InstanceNode.[] RBS::AncestorGraph::InstanceNode.inspect RBS::AncestorGraph::InstanceNode.keyword_init? RBS::AncestorGraph::InstanceNode.members RBS::AncestorGraph::InstanceNode.new RBS::AncestorGraph::SingletonNode#type_name RBS::AncestorGraph::SingletonNode#type_name= RBS::AncestorGraph::SingletonNode.[] RBS::AncestorGraph::SingletonNode.inspect RBS::AncestorGraph::SingletonNode.keyword_init? RBS::AncestorGraph::SingletonNode.members RBS::AncestorGraph::SingletonNode.new RBS::EnvironmentWalker#builder RBS::EnvironmentWalker#each_type_name RBS::EnvironmentWalker#each_type_node RBS::EnvironmentWalker#env RBS::EnvironmentWalker#only_ancestors! RBS::EnvironmentWalker#only_ancestors? RBS::EnvironmentWalker#tsort_each_child RBS::EnvironmentWalker#tsort_each_node RBS::EnvironmentWalker::InstanceNode#type_name RBS::EnvironmentWalker::InstanceNode#type_name= RBS::EnvironmentWalker::InstanceNode.[] RBS::EnvironmentWalker::InstanceNode.inspect RBS::EnvironmentWalker::InstanceNode.keyword_init? RBS::EnvironmentWalker::InstanceNode.members RBS::EnvironmentWalker::InstanceNode.new RBS::EnvironmentWalker::SingletonNode#type_name RBS::EnvironmentWalker::SingletonNode#type_name= RBS::EnvironmentWalker::SingletonNode.[] RBS::EnvironmentWalker::SingletonNode.inspect RBS::EnvironmentWalker::SingletonNode.keyword_init? RBS::EnvironmentWalker::SingletonNode.members RBS::EnvironmentWalker::SingletonNode.new RBS::EnvironmentWalker::TypeNameNode#type_name RBS::EnvironmentWalker::TypeNameNode#type_name= RBS::EnvironmentWalker::TypeNameNode.[] RBS::EnvironmentWalker::TypeNameNode.inspect RBS::EnvironmentWalker::TypeNameNode.keyword_init? RBS::EnvironmentWalker::TypeNameNode.members RBS::EnvironmentWalker::TypeNameNode.new
require "rbs"
require "json"
input = "class BasicObject\n  def initialize: () -> void\nend\nclass Object < BasicObject\nend\nclass Module < Object\nend\nclass Class < Module\n  def new: (*untyped) -> instance\nend\nclass String\nend\nclass Integer\nend\ninterface _Read[A]\n  def read: () -> A\nend\nmodule Marker\n  def tag: () -> String\nend\nclass Box[A] < Object\n  include Marker\n  @value: A\n  # Returns an element\n  %a{reader}\n  def get: () -> A\n  alias item get\n  attr_reader size: Integer\n  def self.empty: () -> bool\nend\ntype maybe[A] = A?\ntype count = Integer\nVALUE: String\n$note: String\nclass Crate = Box\nmodule Mark = Marker\n"
buf, dirs, decls = RBS::Parser.parse_signature(input)
env = RBS::Environment.new
env.add_signature(buffer: buf, directives: dirs, decls: decls)
env = env.resolve_type_names
def id(name)
  RBS::TypeName.parse(name).absolute!
end
box = id("Box")
iface = id("_Read")
marker = id("Marker")
builder = RBS::DefinitionBuilder.new(env: env)
node = RBS::AncestorGraph::InstanceNode.new(type_name: box)
other = RBS::AncestorGraph::InstanceNode[type_name: box]
p [:record, RBS::AncestorGraph::InstanceNode.inspect, RBS::AncestorGraph::InstanceNode.members, RBS::AncestorGraph::InstanceNode.keyword_init?, node.type_name.to_s, node == other]
node.type_name = marker
p [:updated, node.type_name.to_s, node == other]
node = RBS::AncestorGraph::SingletonNode.new(type_name: box)
other = RBS::AncestorGraph::SingletonNode[type_name: box]
p [:record, RBS::AncestorGraph::SingletonNode.inspect, RBS::AncestorGraph::SingletonNode.members, RBS::AncestorGraph::SingletonNode.keyword_init?, node.type_name.to_s, node == other]
node.type_name = marker
p [:updated, node.type_name.to_s, node == other]
node = RBS::EnvironmentWalker::InstanceNode.new(type_name: box)
other = RBS::EnvironmentWalker::InstanceNode[type_name: box]
p [:record, RBS::EnvironmentWalker::InstanceNode.inspect, RBS::EnvironmentWalker::InstanceNode.members, RBS::EnvironmentWalker::InstanceNode.keyword_init?, node.type_name.to_s, node == other]
node.type_name = marker
p [:updated, node.type_name.to_s, node == other]
node = RBS::EnvironmentWalker::SingletonNode.new(type_name: box)
other = RBS::EnvironmentWalker::SingletonNode[type_name: box]
p [:record, RBS::EnvironmentWalker::SingletonNode.inspect, RBS::EnvironmentWalker::SingletonNode.members, RBS::EnvironmentWalker::SingletonNode.keyword_init?, node.type_name.to_s, node == other]
node.type_name = marker
p [:updated, node.type_name.to_s, node == other]
node = RBS::EnvironmentWalker::TypeNameNode.new(type_name: box)
other = RBS::EnvironmentWalker::TypeNameNode[type_name: box]
p [:record, RBS::EnvironmentWalker::TypeNameNode.inspect, RBS::EnvironmentWalker::TypeNameNode.members, RBS::EnvironmentWalker::TypeNameNode.keyword_init?, node.type_name.to_s, node == other]
node.type_name = marker
p [:updated, node.type_name.to_s, node == other]
graph = RBS::AncestorGraph.new(env: env)
g = RBS::AncestorGraph::InstanceNode
a = g.new(type_name: box)
b = g.new(type_name: marker)
p [:index, graph.env.equal?(env), graph.ancestor_builder.class, graph.parents.size, graph.children.size]
graph.build
graph.build_ancestors(a, graph.ancestor_builder.one_instance_ancestors(box))
graph.register(child: a, parent: b)
p [:parents, graph.each_parent(a).map { |item| item.type_name.to_s }, graph.each_child(b).map { |item| item.type_name.to_s }]
p [:closure, graph.each_ancestor(a).map { |item| item.type_name.to_s }, graph.each_descendant(b).map { |item| item.type_name.to_s }]
walker = RBS::EnvironmentWalker.new(env: env)
p [:walker, walker.env.equal?(env), walker.builder.class, walker.only_ancestors?, walker.only_ancestors!.only_ancestors?]
names = []
walker.tsort_each_node { |n| names << n }
result = []
walker.tsort_each_child(RBS::EnvironmentWalker::InstanceNode.new(type_name: box)) { |n| result << n.type_name.to_s }
p [:links, names.size, result]
t = RBS::Parser.parse_type("Box[String]")
names = []
walker.each_type_node(t) { |n| names << n.type_name.to_s }
walker.each_type_name(t) { |n| names << n.to_s }
p [:types, names]
