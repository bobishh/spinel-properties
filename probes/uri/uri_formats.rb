# targets: URI::HTTP#authority URI::HTTP#check_host URI::HTTP#origin URI::HTTP#request_uri URI::HTTP.build URI::Util.make_components_hash URI::WS#request_uri URI::WS.build
require "uri"
args = {host: "example.invalid", path: "/items", query: "a=1", fragment: "tail"}
p [:args, URI::Util.make_components_hash(URI::HTTP, args)]
h = URI::HTTP.build(args)
p [:http, h.authority, h.request_uri, h.origin, h.check_host("example.invalid")]
p [:ws, URI::WS.build(args).request_uri]
begin
  h.check_host("")
rescue URI::InvalidComponentError => e
  p [:empty, e.class]
end
