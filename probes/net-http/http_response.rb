# targets: Net::HTTPResponse.body_permitted? Net::HTTPResponse.exception_type Net::HTTPResponse.read_new Net::HTTPResponse#body Net::HTTPResponse#body= Net::HTTPResponse#body_encoding Net::HTTPResponse#code Net::HTTPResponse#code_type Net::HTTPResponse#decode_content Net::HTTPResponse#decode_content= Net::HTTPResponse#entity Net::HTTPResponse#header Net::HTTPResponse#http_version Net::HTTPResponse#ignore_eof Net::HTTPResponse#ignore_eof= Net::HTTPResponse#inspect Net::HTTPResponse#message Net::HTTPResponse#msg Net::HTTPResponse#read_body Net::HTTPResponse#reading_body Net::HTTPResponse#uri Net::HTTPResponse#uri= Net::HTTPResponse#value Net::HTTPResponse#body_encoding= Net::HTTPResponse#read_header
require "net/http"
require "stringio"
raw = StringIO.new("HTTP/1.1 200 OK\r\nContent-Length: 3\r\n\r\nabc")
io = Net::BufferedIO.new(raw)
r = Net::HTTPResponse.read_new(io)
p [:status, r.http_version, r.code, r.code_type, r.message, r.msg, r.inspect, r.header.equal?(r), r.read_header.equal?(r), r.value]
p [:type, r.class.body_permitted?, r.class.exception_type]
r.body_encoding = "UTF-8"
r.decode_content = false
r.ignore_eof = false
r.uri = URI("http://example.invalid/")
p [:config, r.uri.to_s, r.body_encoding, r.decode_content, r.ignore_eof]
r.reading_body(io, true) { p [:read, r.read_body] }
p [:cached, r.body, r.entity]
r.body = "new"
p [:replace, r.body]
