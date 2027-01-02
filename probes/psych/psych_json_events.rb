# targets: Psych::JSON::RubyEvents#visit_DateTime Psych::JSON::RubyEvents#visit_String Psych::JSON::RubyEvents#visit_Symbol Psych::JSON::RubyEvents#visit_Time Psych::JSON::YAMLEvents#end_document Psych::JSON::YAMLEvents#scalar Psych::JSON::YAMLEvents#start_document Psych::JSON::YAMLEvents#start_mapping Psych::JSON::YAMLEvents#start_sequence Psych::Visitors::JSONTree#accept Psych::Visitors::JSONTree.create
require "psych"
require "date"
v = Psych::Visitors::JSONTree.create
v.push(["true", :x, nil, {"t" => Time.gm(2000, 1, 1)}, DateTime.new(2001, 2, 3)])
p [:events, v.tree.yaml]
h = Psych::JSON::TreeBuilder.new
h.start_stream(Psych::Parser::UTF8)
h.start_document([], [], false)
h.start_mapping(nil, nil, true, 1)
h.scalar("items", nil, nil, true, false, 1)
h.start_sequence(nil, nil, true, 2)
h.scalar("24", "n", nil, true, false, 1)
h.alias("n")
h.end_sequence
h.end_mapping
h.end_document(true)
h.end_stream
p [:builder, h.root.yaml]
