# targets: Psych::Handler#alias Psych::Handler#empty Psych::Handler#end_document Psych::Handler#end_mapping Psych::Handler#end_sequence Psych::Handler#end_stream Psych::Handler#event_location Psych::Handler#scalar Psych::Handler#start_document Psych::Handler#start_mapping Psych::Handler#start_sequence Psych::Handler#start_stream Psych::Handler#streaming?
require "psych"
h = Psych::Handler.new
p [:state, h.streaming?, h.empty, h.event_location(1, 2, 3, 4)]
p [:start_stream, h.start_stream(Psych::Parser::UTF8)]
p [:start_document, h.start_document([], [], false)]
p [:start_mapping, h.start_mapping(nil, nil, true, 1)]
p [:scalar, h.scalar("items", nil, nil, true, false, 1)]
p [:start_sequence, h.start_sequence(nil, nil, true, 2)]
p [:scalar, h.scalar("24", "n", nil, true, false, 1)]
p [:alias, h.alias("n")]
p [:end_sequence, h.end_sequence]
p [:end_mapping, h.end_mapping]
p [:end_document, h.end_document(true)]
p [:end_stream, h.end_stream]
