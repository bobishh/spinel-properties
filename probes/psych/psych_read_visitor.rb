# targets: Psych::Visitors::NoAliasRuby#visit_Psych_Nodes_Alias Psych::Visitors::ToRuby#accept Psych::Visitors::ToRuby#class_loader Psych::Visitors::ToRuby#visit_Psych_Nodes_Alias Psych::Visitors::ToRuby#visit_Psych_Nodes_Document Psych::Visitors::ToRuby#visit_Psych_Nodes_Mapping Psych::Visitors::ToRuby#visit_Psych_Nodes_Scalar Psych::Visitors::ToRuby#visit_Psych_Nodes_Sequence Psych::Visitors::ToRuby#visit_Psych_Nodes_Stream Psych::Visitors::ToRuby.create
require "psych"
stream = Psych.parse_stream("--- {v: [&n 1, *n]}")
v = Psych::Visitors::ToRuby.create
p [:visitor, v.class_loader.class, v.accept(stream)]
document = stream.children.first
map = document.root
sequence = map.children.last
p [:stream, v.visit_Psych_Nodes_Stream(stream), v.visit_Psych_Nodes_Document(document)]
p [:collection, v.visit_Psych_Nodes_Mapping(map), v.visit_Psych_Nodes_Sequence(sequence)]
p [:scalar, v.visit_Psych_Nodes_Scalar(sequence.children.first), v.visit_Psych_Nodes_Alias(sequence.children.last)]
begin
  p [:denied, Psych::Visitors::NoAliasRuby.create.visit_Psych_Nodes_Alias(sequence.children.last)]
rescue Psych::BadAlias => e
  p [:denied, e.class]
end
