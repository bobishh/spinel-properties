# targets: Psych::Handlers::Recorder#alias Psych::Handlers::Recorder#empty Psych::Handlers::Recorder#end_document Psych::Handlers::Recorder#end_mapping Psych::Handlers::Recorder#end_sequence Psych::Handlers::Recorder#end_stream Psych::Handlers::Recorder#events Psych::Handlers::Recorder#scalar Psych::Handlers::Recorder#start_document Psych::Handlers::Recorder#start_mapping Psych::Handlers::Recorder#start_sequence Psych::Handlers::Recorder#start_stream
require "rubygems"
require "psych"
require "psych/handlers/recorder"
record = Psych::Handlers::Recorder.new
record.start_stream(1)
record.start_document([], [], false)
record.start_mapping(nil, nil, true, 1)
record.scalar("items", nil, nil, true, false, 1)
record.start_sequence(nil, nil, true, 2)
record.scalar("one", "label", nil, true, false, 1)
record.alias("label")
record.end_sequence
record.end_mapping
record.end_document(true)
record.end_stream
parser_events = Psych::Handlers::Recorder.new
parser = Psych::Parser.new(parser_events)
parser.parse("---\nitems: [&label one, *label]\n")
p [record.events, record.events == parser_events.events]
record.empty
p record.events.last
begin
  parser.parse("[")
rescue Psych::SyntaxError => error
  p error.class
end
