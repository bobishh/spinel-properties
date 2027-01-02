# targets: Psych::Visitors::Emitter#visit_Psych_Nodes_Alias Psych::Visitors::Emitter#visit_Psych_Nodes_Document Psych::Visitors::Emitter#visit_Psych_Nodes_Mapping Psych::Visitors::Emitter#visit_Psych_Nodes_Scalar Psych::Visitors::Emitter#visit_Psych_Nodes_Sequence Psych::Visitors::Emitter#visit_Psych_Nodes_Stream Psych::Visitors::Visitor#accept Psych::Visitors::Visitor.dispatch_cache
require "psych"
require "stringio"
stream = Psych.parse_stream("--- {v: [&n 1, *n]}")
cache = Psych::Visitors::Visitor.dispatch_cache
p [:dispatch, cache[stream.class], cache[Psych::Nodes::Scalar]]
io = StringIO.new
visitor = Psych::Visitors::Emitter.new(io)
visitor.accept(stream)
p [:output, io.string, Psych.safe_load(io.string, aliases: true)]
