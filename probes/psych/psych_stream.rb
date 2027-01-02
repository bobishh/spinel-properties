# targets: Psych::Handlers::DocumentStream#end_document Psych::Handlers::DocumentStream#start_document Psych::Stream::Emitter#end_document Psych::Stream::Emitter#streaming? Psych::Streaming#start Psych::Streaming::ClassMethods#new
require "psych"
require "stringio"
out = StringIO.new
stream = Psych::Stream.new(out)
stream.start do |writer|
  writer.push([1, 2])
  writer.push(false)
end
p [:stream, out.string, Psych.load_stream(out.string)]
io = StringIO.new
emitter = Psych::Stream::Emitter.new(io)
emitter.start_stream(1)
emitter.start_document([], [], false)
emitter.scalar("one", nil, nil, true, false, 1)
emitter.end_document
emitter.end_stream
p [:emitter, emitter.streaming?, io.string]
docs = []
handler = Psych::Handlers::DocumentStream.new { |doc| docs << doc.to_ruby }
handler.start_stream(1)
handler.start_document([], [], false)
handler.scalar("two", nil, nil, true, false, 1)
handler.end_document(true)
handler.end_stream
p [:documents, docs]
