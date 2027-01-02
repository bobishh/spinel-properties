# targets: Psych::Visitors::Emitter#visit_Psych_Nodes_Stream Psych::Visitors::Emitter#visit_Psych_Nodes_Document Psych::Visitors::Emitter#visit_Psych_Nodes_Mapping Psych::Visitors::Emitter#visit_Psych_Nodes_Scalar Psych::Visitors::Emitter#visit_Psych_Nodes_Sequence Psych::Visitors::Emitter#visit_Psych_Nodes_Alias
require "psych"
require "stringio"
# Open a full YAML context for each callback and compare the emitted bytes.
class FlowEmitter < Psych::Visitors::Emitter
  attr_reader :handler
end
stream = Psych.parse_stream("--- {items: [&n 42, *n]}\n")
document = stream.children.first
mapping = document.root
key,sequence = mapping.children
scalar,reference = sequence.children
[:stream,:document,:mapping,:sequence,:scalar,:alias].each do |depth|
  io = StringIO.new
  visitor = FlowEmitter.new(io)
  h = visitor.handler
  if depth == :stream
    visitor.visit_Psych_Nodes_Stream(stream)
  else
    h.start_stream(stream.encoding)
    if depth == :document
      visitor.visit_Psych_Nodes_Document(document)
    else
      h.start_document(document.version,document.tag_directives,document.implicit)
      if depth == :mapping
        visitor.visit_Psych_Nodes_Mapping(mapping)
      else
        h.start_mapping(mapping.anchor,mapping.tag,mapping.implicit,mapping.style)
        visitor.visit_Psych_Nodes_Scalar(key)
        if depth == :sequence
          visitor.visit_Psych_Nodes_Sequence(sequence)
        else
          h.start_sequence(sequence.anchor,sequence.tag,sequence.implicit,sequence.style)
          visitor.visit_Psych_Nodes_Scalar(scalar)
          depth == :alias ? visitor.visit_Psych_Nodes_Alias(reference) : visitor.accept(reference)
          h.end_sequence
        end
        h.end_mapping
      end
      h.end_document(document.implicit_end)
    end
    h.end_stream
  end
  p [:rendered,depth,io.string,Psych.safe_load(io.string,aliases: true)]
end
