# targets: Psych::Nodes::Mapping#anchor Psych::Nodes::Mapping#anchor= Psych::Nodes::Mapping#implicit Psych::Nodes::Mapping#implicit= Psych::Nodes::Mapping#style Psych::Nodes::Mapping#style= Psych::Nodes::Mapping#tag Psych::Nodes::Mapping#tag= Psych::Nodes::Sequence#anchor Psych::Nodes::Sequence#anchor= Psych::Nodes::Sequence#implicit Psych::Nodes::Sequence#implicit= Psych::Nodes::Sequence#style Psych::Nodes::Sequence#style= Psych::Nodes::Sequence#tag Psych::Nodes::Sequence#tag=
require "psych"
[Psych::Nodes::Mapping.new, Psych::Nodes::Sequence.new].each do |n|
  p [:initial, n.class, n.anchor, n.implicit, n.style, n.tag, n.to_ruby]
  n.anchor = "items"
  n.implicit = false
  n.style = 2
  n.tag = n.mapping? ? "tag:yaml.org,2002:map" : "tag:yaml.org,2002:seq"
  p [:changed, n.class, n.anchor, n.implicit, n.style, n.tag, n.to_ruby]
end
