# targets: Gem::Net::BufferedIO#read_timeout= Gem::Net::BufferedIO#write_timeout= Gem::Net::BufferedIO#continue_timeout= Gem::Net::BufferedIO#debug_output= Gem::Net::BufferedIO#read_timeout Gem::Net::BufferedIO#write_timeout Gem::Net::BufferedIO#continue_timeout Gem::Net::BufferedIO#debug_output Gem::Net::BufferedIO#io Gem::Net::BufferedIO#inspect Gem::Net::HTTPResponse.read_new Gem::Net::HTTPHeader#[]= Gem::Net::HTTPResponse#header Gem::Net::HTTPResponse#read_header Gem::Net::HTTPResponse#response Gem::Net::HTTPResponse#inspect Gem::Net::HTTPResponse.body_permitted? Gem::Net::HTTPResponse.exception_type Gem::Net::HTTPResponse#code_type Gem::Net::HTTPResponse#error_type Gem::Net::HTTPResponse#http_version Gem::Net::HTTPResponse#code Gem::Net::HTTPResponse#message Gem::Net::HTTPResponse#msg Gem::Net::HTTPResponse#value Gem::Net::HTTPResponse#uri= Gem::Net::HTTPResponse#decode_content= Gem::Net::HTTPResponse#ignore_eof= Gem::Net::HTTPResponse#uri Gem::Net::HTTPResponse#body_encoding Gem::Net::HTTPResponse#decode_content Gem::Net::HTTPResponse#ignore_eof Gem::Net::HTTPResponse#reading_body Gem::Net::HTTPResponse#read_body Gem::Net::HTTPResponse#body Gem::Net::HTTPResponse#entity Gem::Net::BufferedIO#eof? Gem::Net::HTTPResponse#body= Gem::Net::BufferedIO#close Gem::Net::BufferedIO#closed? Gem::Net::HTTPResponse#error! Gem::Net::HTTPExceptions#data Gem::Net::HTTPExceptions#response Gem::Net::HTTPResponse#body_encoding=
require "rubygems"
require "rubygems/vendored_net_http"
require "stringio"
s = StringIO.new("HTTP/1.1 200 OK\r\nContent-Length: 5\r\n\r\nhello")
io = Gem::Net::BufferedIO.new(s)
io.read_timeout = 1
io.write_timeout = 2
io.continue_timeout = 3
io.debug_output = StringIO.new
p io.read_timeout,io.write_timeout,io.continue_timeout,io.debug_output.string,io.io.equal?(s),io.inspect.include?("BufferedIO")
res = Gem::Net::HTTPResponse.read_new(io)
res["X-Value"] = "ok"
p res.header["X-Value"],res.read_header.equal?(res),res.response.equal?(res),res.inspect
p res.class.body_permitted?,res.class.exception_type.name,res.code_type.name,res.error_type.name
p res.http_version,res.code,res.message,res.msg,res.value
res.uri = Gem::URI.parse("http://example.invalid/")
res.body_encoding = "UTF-8"
res.decode_content = false
res.ignore_eof = false
p res.uri.to_s,res.body_encoding.name,res.decode_content,res.ignore_eof
res.reading_body(io,true) { p res.read_body }
p res.body,res.entity,io.eof?
res.body = "changed"
p res.body
io.close
p io.closed?
bad = Gem::Net::HTTPNotFound.new("1.1","404","Missing")
begin
  bad.error! # outcome Gem::Net::HTTPClientException
rescue Gem::Net::HTTPClientException => ex
  p ex.message,ex.data.code,ex.response.code
end
