# targets: Net::HTTPResponse::Inflater#bytes_inflated Net::HTTPResponse::Inflater#finish Net::HTTPResponse::Inflater#inflate_adapter Net::HTTPResponse::Inflater#read Net::HTTPResponse::Inflater#read_all
require "net/http"
require "stringio"
require "zlib"
data = Zlib.gzip("abc")
io = Net::BufferedIO.new(StringIO.new(data))
reader = Net::HTTPResponse::Inflater.new(io)
out = +""
p [:initial, reader.bytes_inflated, reader.inflate_adapter(out).class]
reader.read(1, out)
reader.read_all(out)
reader.finish
p [:done, reader.bytes_inflated, out]
