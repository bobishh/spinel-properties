# targets: Net::HTTPGenericRequest::Chunker#finish Net::HTTPGenericRequest::Chunker#write
require "net/http"
require "stringio"
out = StringIO.new
chunker = Net::HTTPGenericRequest::Chunker.new(out)
p [:bytes, chunker.write("abc"), chunker.write("é")]
chunker.finish
p [:wire, out.string.bytes]
