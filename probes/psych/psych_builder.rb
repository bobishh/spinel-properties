# targets: Psych::TreeBuilder#alias Psych::TreeBuilder#end_document Psych::TreeBuilder#end_mapping Psych::TreeBuilder#end_sequence Psych::TreeBuilder#end_stream Psych::TreeBuilder#event_location Psych::TreeBuilder#root Psych::TreeBuilder#scalar Psych::TreeBuilder#start_document Psych::TreeBuilder#start_mapping Psych::TreeBuilder#start_sequence Psych::TreeBuilder#start_stream
require "psych"
h = Psych::TreeBuilder.new
h.event_location(1, 2, 3, 4)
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
p [:built, h.root.to_ruby, h.root.start_line, h.root.end_column, h.root.yaml]
