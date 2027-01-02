# targets: Gem::Net::HTTPHeader#initialize_http_header Gem::Net::HTTPGenericRequest#[]= Gem::Net::HTTPHeader#add_field Gem::Net::HTTPHeader#size Gem::Net::HTTPHeader#length Gem::Net::HTTPHeader#key? Gem::Net::HTTPHeader#[] Gem::Net::HTTPHeader#get_fields Gem::Net::HTTPHeader#fetch Gem::Net::HTTPHeader#to_hash Gem::Net::HTTPHeader#each Gem::Net::HTTPHeader#each_key Gem::Net::HTTPHeader#each_name Gem::Net::HTTPHeader#each_value Gem::Net::HTTPHeader#each_header Gem::Net::HTTPHeader#each_capitalized_name Gem::Net::HTTPHeader#each_capitalized Gem::Net::HTTPHeader#canonical_each Gem::Net::HTTPHeader#delete Gem::Net::HTTPHeader#connection_close? Gem::Net::HTTPHeader#connection_keep_alive? Gem::Net::HTTPHeader#chunked? Gem::Net::HTTPHeader#set_range Gem::Net::HTTPHeader#range Gem::Net::HTTPHeader#range= Gem::Net::HTTPHeader#content_range Gem::Net::HTTPHeader#range_length Gem::Net::HTTPHeader#content_length= Gem::Net::HTTPHeader#content_type= Gem::Net::HTTPHeader#content_length Gem::Net::HTTPHeader#content_type Gem::Net::HTTPHeader#set_content_type Gem::Net::HTTPHeader#main_type Gem::Net::HTTPHeader#sub_type Gem::Net::HTTPHeader#type_params Gem::Net::HTTPGenericRequest#inspect Gem::Net::HTTPGenericRequest#method Gem::Net::HTTPGenericRequest#path Gem::Net::HTTPGenericRequest#request_body_permitted? Gem::Net::HTTPGenericRequest#response_body_permitted? Gem::Net::HTTPGenericRequest#decode_content Gem::Net::HTTPGenericRequest#body_exist? Gem::Net::HTTPGenericRequest#update_uri Gem::Net::HTTPGenericRequest#uri Gem::Net::HTTPGenericRequest#body_stream= Gem::Net::HTTPGenericRequest#body_stream Gem::Net::HTTPGenericRequest#body= Gem::Net::HTTPGenericRequest#body Gem::Net::HTTPHeader#form_data= Gem::Net::HTTPHeader#set_form_data Gem::Net::HTTPHeader#set_form Gem::Net::HTTPGenericRequest#exec Gem::Net::HTTPGenericRequest#pretty_print Gem::Net::HTTPGenericRequest#set_body_internal Gem::Net::HTTPGenericRequest::Chunker#write Gem::Net::HTTPGenericRequest::Chunker#finish
require "rubygems"
require "rubygems/vendored_net_http"
require "stringio"
require "pp"
uri = Gem::URI.parse("http://example.invalid/file?q=1")
req = Gem::Net::HTTP::Post.new(uri)
req.initialize_http_header("X-Tag"=>"One")
req["Connection"] = "keep-alive"
req.add_field("x-tag","Two")
p req.size,req.length,req.key?("x-tag"),req["x-tag"],req.get_fields("x-tag"),req.fetch("absent","none"),req.to_hash
req.each { |k,v| p k,v }
req.each_key { |k| p k }
req.each_name { |k| p k }
req.each_value { |v| p v }
req.each_header { |k,v| p k,v }
req.each_capitalized_name { |k| p k }
req.each_capitalized { |k,v| p k,v }
req.canonical_each { |k,v| p k,v }
p req.delete("x-tag"),req.connection_close?,req.connection_keep_alive?,req.chunked?
req.set_range(3,4)
p req.range
req.range = 2..8
req["Content-Range"] = "bytes 2-8/30"
p req.content_range,req.range_length
req.content_length = 7
req.content_type = "text/plain"
p req.content_length,req.content_type
req.set_content_type("text/plain",{"charset"=>"utf-8"})
p req.main_type,req.sub_type,req.type_params
p req.inspect,req.method,req.path,req.request_body_permitted?,req.response_body_permitted?,req.decode_content,req.body_exist?
req.update_uri("example.invalid",8080,false)
p req.uri.to_s
req.body_stream = StringIO.new("stream")
p req.body_stream.read
req.body = "data"
p req.body
req.form_data = {"q"=>"a b"}
p req.body
req.set_form_data([["a","1"],["a","2"]])
p req.body
req.set_form({"name"=>"test"})
out = StringIO.new
req.exec(Gem::Net::BufferedIO.new(out),"1.1",req.path)
p out.string
req.pretty_print(PP.new(out))
p out.string.include?("POST")
req = Gem::Net::HTTP::Post.new("/")
req.set_body_internal("ok")
p req.body
data = StringIO.new
chunk = Gem::Net::HTTPGenericRequest::Chunker.new(data)
chunk.write("abc")
chunk.finish
p data.string
