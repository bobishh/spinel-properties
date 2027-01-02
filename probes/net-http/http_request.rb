# targets: Net::HTTPGenericRequest#[]= Net::HTTPGenericRequest#body Net::HTTPGenericRequest#body= Net::HTTPGenericRequest#body_exist? Net::HTTPGenericRequest#body_stream Net::HTTPGenericRequest#body_stream= Net::HTTPGenericRequest#decode_content Net::HTTPGenericRequest#inspect Net::HTTPGenericRequest#method Net::HTTPGenericRequest#path Net::HTTPGenericRequest#pretty_print Net::HTTPGenericRequest#request_body_permitted? Net::HTTPGenericRequest#response_body_permitted? Net::HTTPGenericRequest#set_body_internal Net::HTTPGenericRequest#update_uri Net::HTTPGenericRequest#uri
require "net/http"
require "pp"
require "stringio"
r = Net::HTTP::Post.new(URI.parse("http://example.invalid/a?q=1"))
r["x-test"] = "ok"
p [:request, r.method, r.path, r.uri.to_s, r.inspect, r.request_body_permitted?, r.response_body_permitted?, r.body_exist?, r.decode_content]
r.body = "abc"
p [:body, r.body, r.body_stream]
s = StringIO.new("data")
r.body_stream = s
p [:stream, r.body, r.body_stream == s]
r.body_stream = nil
r.set_body_internal("new")
r.update_uri("example.invalid", 8080, false)
out = +""
q = PP.new(out, 80)
r.pretty_print(q)
q.flush
p [:updated, r.uri.to_s, r.body, out.include?("POST")]
