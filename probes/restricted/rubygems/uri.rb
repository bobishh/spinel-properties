# targets: Gem.URI Gem::URI.const_missing Gem::URI.split Gem::URI.parse Gem::URI::Generic#to_s Gem::URI.join Gem::URI.for Gem::URI.extract Gem::URI.regexp Gem::URI.get_encoding Gem::URI.register_scheme Gem::URI.scheme_list Gem::URI.parser= Gem::URI.encode_www_form Gem::URI.decode_www_form Gem::URI.encode_uri_component Gem::URI.decode_uri_component Gem::URI.encode_www_form_component Gem::URI.decode_www_form_component Gem::URI::RFC2396_Parser#pattern Gem::URI::RFC2396_Parser#inspect Gem::URI::RFC2396_Parser#regexp Gem::URI::RFC2396_Parser#split Gem::URI::RFC2396_Parser#parse Gem::URI::RFC2396_Parser#join Gem::URI::RFC2396_Parser#extract Gem::URI::RFC2396_Parser#make_regexp Gem::URI::RFC2396_Parser#escape Gem::URI::RFC2396_Parser#unescape Gem::URI::RFC3986_Parser#inspect Gem::URI::RFC3986_Parser#regexp Gem::URI::RFC3986_Parser#split Gem::URI::RFC3986_Parser#parse Gem::URI::RFC3986_Parser#join Gem::URI::RFC3986_Parser#extract Gem::URI::RFC3986_Parser#make_regexp Gem::URI::RFC3986_Parser#escape Gem::URI::RFC3986_Parser#unescape Gem::URI::Util.make_components_hash Gem::URI::Generic.component Gem::URI::Generic.default_port Gem::URI::Generic.use_registry Gem::URI::Generic.build Gem::URI::Generic.build2 Gem::URI::Generic#scheme= Gem::URI::Generic#host= Gem::URI::Generic#hostname= Gem::URI::Generic#port= Gem::URI::Generic#userinfo= Gem::URI::Generic#user= Gem::URI::Generic#password= Gem::URI::Generic#path= Gem::URI::Generic#query= Gem::URI::Generic#fragment= Gem::URI::Generic#to_str Gem::URI::Generic#inspect Gem::URI::Generic#authority Gem::URI::Generic#default_port Gem::URI::Generic#scheme Gem::URI::Generic#host Gem::URI::Generic#hostname Gem::URI::Generic#port Gem::URI::Generic#userinfo Gem::URI::Generic#user Gem::URI::Generic#password Gem::URI::Generic#decoded_user Gem::URI::Generic#decoded_password Gem::URI::Generic#path Gem::URI::Generic#query Gem::URI::Generic#fragment Gem::URI::Generic#registry Gem::URI::Generic#component Gem::URI::Generic#select Gem::URI::Generic#absolute Gem::URI::Generic#absolute? Gem::URI::Generic#relative? Gem::URI::Generic#hierarchical? Gem::URI::Generic#parser Gem::URI::Generic#== Gem::URI::Generic#eql? Gem::URI::Generic#hash Gem::URI::Generic#normalize Gem::URI::Generic#normalize! Gem::URI::Generic#merge Gem::URI::Generic#+ Gem::URI::Generic#merge! Gem::URI::Generic#route_to Gem::URI::Generic#route_from Gem::URI::Generic#- Gem::URI::Generic#coerce Gem::URI::Generic#find_proxy Gem::URI::Generic.use_proxy? Gem::URI::Generic#opaque= Gem::URI::Generic#opaque Gem::URI::Generic#registry= Gem::URI::HTTP#check_host Gem::URI::HTTP#authority Gem::URI::HTTP#origin Gem::URI::HTTP#request_uri Gem::URI::HTTP.build Gem::URI::WS.build Gem::URI::WS#request_uri Gem::Uri.parse! Gem::Uri.parse Gem::Uri#method_missing Gem::Uri#redacted Gem::Uri#to_s Gem::Uri#redact_credentials_from Gem::Uri.redact Gem::UriFormatter#normalize Gem::UriFormatter#uri Gem::UriFormatter#escape Gem::UriFormatter#unescape
require "rubygems"
require "rubygems/vendor/uri/lib/uri"
require "rubygems/uri"
require "rubygems/uri_formatter"
base = "https://EXAMPLE.invalid/a/b"
u = Gem.URI(base)
p Gem::URI.const_missing(:REGEXP).name
p Gem::URI.split(base), Gem::URI.parse(base).to_s, Gem::URI.join(base, "../c").to_s
p Gem::URI.for(*Gem::URI.split(base)).to_s
p Gem::URI.extract("see #{base} next"), Gem::URI.regexp(["https"]).match?(base)
p Gem::URI.get_encoding("utf-8").name
Gem::URI.register_scheme("FIXTURE", Gem::URI::Generic)
p Gem::URI.scheme_list["FIXTURE"].name
Gem::URI.parser = Gem::URI::RFC3986_PARSER
encoded = Gem::URI.encode_www_form([["a","+"],["a","a b"]])
p encoded, Gem::URI.decode_www_form(encoded)
p Gem::URI.decode_uri_component(Gem::URI.encode_uri_component("é +"))
p Gem::URI.decode_www_form_component(Gem::URI.encode_www_form_component("é +"))
p Gem::URI::RFC2396_PARSER.pattern.keys.sort
[Gem::URI::RFC2396_PARSER,Gem::URI::RFC3986_PARSER].each do |parser|
  p parser.inspect.include?("Parser"), parser.regexp.keys.sort
  p parser.split(base), parser.parse(base).to_s, parser.join(base,"./a").to_s
  p parser.extract("see #{base}"), parser.make_regexp.match?(base)
  p parser.unescape(parser.escape("a b"))
end
p Gem::URI::Util.make_components_hash(Gem::URI::HTTP, {host: "example.invalid"})
p Gem::URI::Generic.component, Gem::URI::Generic.default_port, Gem::URI::Generic.use_registry
g = Gem::URI::Generic.build(scheme:"fixture",host:"example.invalid",path:"/a")
p Gem::URI::Generic.build2(scheme:"fixture",host:"example.invalid",path:"/a b").to_s
g.scheme = "demo"
g.host = "EXAMPLE.invalid"
g.hostname = "2001:db8::1"
g.port = 8000
g.userinfo = "sample"
g.user = "name%20one"
g.password = nil
g.path = "/a/b"
g.query = "a b"
g.fragment = "top"
p g.to_str,g.inspect,g.authority,g.default_port,g.scheme,g.host,g.hostname,g.port
p g.userinfo,g.user,g.password,g.decoded_user,g.decoded_password,g.path,g.query,g.fragment,g.registry
p g.component,g.select(:host,:path),g.absolute,g.absolute?,g.relative?,g.hierarchical?,g.parser.class.name
p g == g.dup,g.eql?(g.dup),g.hash == g.dup.hash
p g.normalize.to_s,g.normalize!.to_s,g.merge("d").to_s,(g+"d").to_s
h = u.dup
h.merge!("../e")
p h.to_s,u.route_to(h).to_s,u.route_from(h).to_s,(u-h).to_s,g.coerce(base).map(&:to_s)
p g.find_proxy({}), Gem::URI::Generic.use_proxy?("example.invalid",nil,80,".invalid")
opaque = Gem::URI.parse("urn:a")
opaque.opaque = "b"
p opaque.opaque
begin
  g.registry = "x" # outcome Gem::URI::InvalidURIError
rescue Gem::URI::InvalidURIError => ex
  p ex.class.name
end
p u.check_host("example.invalid"),u.authority,u.origin,u.request_uri
p Gem::URI::HTTP.build(host:"example.invalid",path:"/a").to_s
p Gem::URI::WS.build(host:"example.invalid",path:"/ws").request_uri
p Gem::Uri.parse!(base).to_s, Gem::Uri.parse("https://example.invalid/a b").to_s
wrapper = Gem::Uri.new(base)
p wrapper.method_missing(:host), wrapper.redacted.to_s, wrapper.redact_credentials_from("see #{base}"), Gem::Uri.redact(base).to_s
fmt = Gem::UriFormatter.new("example.invalid/a b")
p fmt.normalize, fmt.uri, Gem::UriFormatter.new(fmt.escape).unescape
