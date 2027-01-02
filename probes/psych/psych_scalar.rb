# targets: Psych::Nodes::Scalar#anchor Psych::Nodes::Scalar#anchor= Psych::Nodes::Scalar#plain Psych::Nodes::Scalar#plain= Psych::Nodes::Scalar#quoted Psych::Nodes::Scalar#quoted= Psych::Nodes::Scalar#style Psych::Nodes::Scalar#style= Psych::Nodes::Scalar#tag Psych::Nodes::Scalar#tag= Psych::Nodes::Scalar#value Psych::Nodes::Scalar#value= Psych::Nodes::Alias#anchor Psych::Nodes::Alias#anchor=
require "psych"
s = Psych::Nodes::Scalar.new("false")
a = Psych::Nodes::Alias.new("x")
p [:initial, s.value, s.anchor, s.plain, s.quoted, s.style, s.tag, s.to_ruby, a.anchor]
s.value = "true"
s.anchor = "item"
a.anchor = s.anchor
s.plain = false
s.quoted = true
s.tag = "tag:yaml.org,2002:str"
s.style = Psych::Nodes::Scalar::DOUBLE_QUOTED
p [:quoted, s.value, s.anchor, s.plain, s.quoted, s.style, s.tag, s.to_ruby, a.anchor]
