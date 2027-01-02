# targets: Prism::Node#deconstruct
require "prism"
# A labelled node with concrete inspection inherits the abstract pattern API.
class LabelledNode < Prism::Node
  def initialize(location)
    @location = location
  end
  def inspect = "LabelledNode(#{location.slice})"
end
leaf = Prism.parse("12").value.statements.body.first
p [:concrete,leaf.deconstruct]
node = LabelledNode.new(leaf.location)
begin
  p [:abstract,node.deconstruct]
rescue NoMethodError => e
  p [:error,e.class,e.message.include?("child_nodes"),e.message.include?("LabelledNode(12)")]
end
