# targets: URI::Generic.build URI::Generic.build2 URI::Generic.component URI::Generic.default_port URI::Generic.use_registry URI::Generic#absolute URI::Generic#absolute? URI::Generic#relative? URI::Generic#authority URI::Generic#component URI::Generic#default_port URI::Generic#hierarchical? URI::Generic#host URI::Generic#host= URI::Generic#hostname URI::Generic#hostname= URI::Generic#fragment URI::Generic#fragment= URI::Generic#scheme URI::Generic#scheme= URI::Generic#registry URI::Generic#registry= URI::Generic#path URI::Generic#path= URI::Generic#port URI::Generic#port= URI::Generic#query URI::Generic#query= URI::Generic#parser URI::Generic#inspect URI::Generic#select URI::Generic#to_s URI::Generic#to_str URI::Generic#opaque URI::Generic#opaque=
require "uri"
k = URI::Generic
x = k.build(scheme: "local", host: "example.invalid", path: "/a")
p [:class, k.component, k.default_port, k.use_registry, k.build2(path: "a b").to_s]
p [:shape, x.absolute, x.absolute?, x.relative?, x.hierarchical?, x.authority, x.component, x.default_port, x.parser.class]
x.scheme = "demo"
x.host = "other.invalid"
x.hostname = "::1"
x.port = 1234
x.path = "/b"
x.query = "x=1"
x.fragment = "end"
p [:fields, x.scheme, x.host, x.hostname, x.port, x.path, x.query, x.fragment, x.registry]
p [:render, x.inspect, x.to_s, x.to_str, x.select(:path, :port)]
y = k.build(scheme: "test", opaque: "first")
y.opaque = "second"
p [:opaque, y.opaque, y.to_s]
begin
  x.registry = "abc"
rescue StandardError => e
  p [:registry, e.class]
end
