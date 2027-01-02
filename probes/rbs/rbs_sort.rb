# targets: TSort#each_strongly_connected_component TSort#each_strongly_connected_component_from TSort#strongly_connected_components TSort#tsort TSort#tsort_each TSort#tsort_each_child TSort#tsort_each_node TSort.each_strongly_connected_component TSort.each_strongly_connected_component_from TSort.strongly_connected_components TSort.tsort TSort.tsort_each
require "rbs"
require "json"
require "tsort"
class Imports
  include TSort
  def initialize(edges)
    @edges = edges
  end
  def tsort_each_node(&block) = @edges.each_key(&block)
  def tsort_each_child(key, &block) = @edges.fetch(key).each(&block)
end
g = Imports.new({a: [:b], b: [:c], c: []})
nodes = g.method(:tsort_each_node)
children = g.method(:tsort_each_child)
p [:ordered, g.tsort, g.tsort_each.to_a, TSort.tsort(nodes, children), TSort.tsort_each(nodes, children).to_a]
p [:components, g.strongly_connected_components, g.each_strongly_connected_component.to_a, g.each_strongly_connected_component_from(:b).to_a]
p [:direct, TSort.strongly_connected_components(nodes, children), TSort.each_strongly_connected_component(nodes, children).to_a, TSort.each_strongly_connected_component_from(:b, children).to_a]
begin
  p [:cycle, Imports.new({a: [:b], b: [:a]}).tsort]
rescue TSort::Cyclic => e
  p [:cycle, e.class]
end
abstract = Object.new.extend(TSort)
begin
  abstract.tsort_each_node {}
rescue NotImplementedError => e
  p [:nodes, e.class]
end
begin
  abstract.tsort_each_child(:a) {}
rescue NotImplementedError => e
  p [:children, e.class]
end
