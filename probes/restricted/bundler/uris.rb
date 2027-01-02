# targets: Bundler.URI Bundler::URI.parse Bundler::URI::RFC3986_Parser#parse Bundler::URI::RFC3986_Parser#split Bundler::URI.for Bundler::URI::Generic#query= Bundler::URI::Generic#fragment= Bundler::URI::Generic#default_port Bundler::URI::Generic.default_port Bundler::URI::Generic#to_s Bundler::URI::Generic#userinfo Bundler::URI.extract Bundler::URI::RFC3986_Parser#extract Bundler::URI::RFC2396_Parser#extract Bundler::URI::RFC2396_Parser#make_regexp Bundler::URI.regexp Bundler::URI::RFC3986_Parser#make_regexp Bundler::URI.split Bundler::URI.get_encoding Bundler::URI.encode_www_form Bundler::URI.encode_www_form_component Bundler::URI.decode_www_form Bundler::URI.decode_www_form_component Bundler::URI.encode_uri_component Bundler::URI.decode_uri_component Bundler::URI.const_missing Bundler::URI.scheme_list Bundler::URI::Generic.component Bundler::URI::Generic.use_registry Bundler::URI::Generic.use_proxy? Bundler::URI.register_scheme Bundler::URI.join Bundler::URI::RFC3986_Parser#join Bundler::URI::Generic#merge Bundler::URI::Generic#parser Bundler::URI::Generic#absolute? Bundler::URI::Generic#authority Bundler::URI::Generic#path Bundler::URI::Generic#query Bundler::URI::Generic#fragment Bundler::URI::RFC2396_Parser#inspect Bundler::URI::RFC2396_Parser#parse Bundler::URI::RFC2396_Parser#split Bundler::URI::RFC2396_Parser#regexp Bundler::URI::RFC2396_Parser#escape Bundler::URI::RFC2396_Parser#unescape Bundler::URI::RFC2396_Parser#join Bundler::URI::RFC3986_Parser#inspect Bundler::URI::RFC3986_Parser#regexp Bundler::URI::RFC3986_Parser#escape Bundler::URI::RFC3986_Parser#unescape Bundler::URI::RFC2396_Parser#pattern Bundler::URI.parser= Bundler::URI::Generic.build Bundler::URI::Generic#scheme= Bundler::URI::Generic#hostname= Bundler::URI::Generic#host= Bundler::URI::Generic#port= Bundler::URI::Generic#port Bundler::URI::Generic#userinfo= Bundler::URI::Generic#path= Bundler::URI::Generic#opaque= Bundler::URI::Generic#absolute Bundler::URI::Generic#relative? Bundler::URI::Generic#component Bundler::URI::Generic#hierarchical? Bundler::URI::Generic#select Bundler::URI::Generic#host Bundler::URI::Generic#inspect Bundler::URI::Generic#to_str Bundler::URI::Generic#registry Bundler::URI::Generic#opaque Bundler::URI::Generic#hostname Bundler::URI::Generic#find_proxy Bundler::URI::Generic#scheme Bundler::URI::Generic#normalize Bundler::URI::Generic#normalize! Bundler::URI::Generic#coerce Bundler::URI::Generic#merge! Bundler::URI::Generic#== Bundler::URI::Generic#registry= Bundler::URI::Generic#+ Bundler::URI::Generic#- Bundler::URI::Generic#route_from Bundler::URI::Generic#route_to Bundler::URI::Generic#eql? Bundler::URI::Generic#hash Bundler::URI::Generic.build2 Bundler::URI::Generic#user= Bundler::URI::Generic#password= Bundler::URI::Generic#user Bundler::URI::Generic#password Bundler::URI::Generic#decoded_user Bundler::URI::Generic#decoded_password Bundler::URICredentialsFilter.credential_filtered_string Bundler::URI::HTTP.build Bundler::URI::Util.make_components_hash Bundler::URI::HTTP#check_host Bundler::URI::HTTP#authority Bundler::URI::HTTP#origin Bundler::URI::HTTP#request_uri Bundler::URI::WS.build Bundler::URI::WS#request_uri Bundler::URI::FTP.build Bundler::URI::FTP#typecode= Bundler::URI::FTP.new2 Bundler::URI::FTP#path Bundler::URI::FTP#to_s Bundler::URI::FTP#typecode Bundler::URI::File.build Bundler::URI::File#set_host Bundler::URI::File#set_userinfo Bundler::URI::File#set_port Bundler::URI::File#check_userinfo Bundler::URI::File#check_user Bundler::URI::File#check_password Bundler::URI::LDAP.build Bundler::URI::LDAP#dn= Bundler::URI::LDAP#attributes= Bundler::URI::LDAP#scope= Bundler::URI::LDAP#filter= Bundler::URI::LDAP#extensions= Bundler::URI::LDAP#dn Bundler::URI::LDAP#attributes Bundler::URI::LDAP#scope Bundler::URI::LDAP#filter Bundler::URI::LDAP#extensions Bundler::URI::LDAP#hierarchical? Bundler::URI::MailTo.build Bundler::URI::MailTo#to= Bundler::URI::MailTo#headers= Bundler::URI::MailTo#to Bundler::URI::MailTo#headers Bundler::URI::MailTo#to_s Bundler::URI::MailTo#to_mailtext Bundler::URI::MailTo#to_rfc822text Bundler::URI::FTP#merge Bundler::URI::File#set_user Bundler::URI::File#set_password
require "rubygems"
require "bundler"
require "bundler/vendored_uri"
require "bundler/vendor/uri/lib/uri"
require "bundler/uri_credentials_filter"
u = Bundler::URI
generic = u::Generic
address = "https://EXAMPLE.invalid/a/b?size=2#top"
p [Bundler.URI(address).to_s,u.extract("see #{address} here"),u.regexp(["https"]).match?(address),u.split(address),u.get_encoding("utf-8").name]
form = u.encode_www_form("word"=>"one two","limit"=>"2")
p [form,u.decode_www_form(form),u.decode_www_form_component(u.encode_www_form_component("a + b")),u.decode_uri_component(u.encode_uri_component("b + c"))]
p [u::REGEXP.name,u.scheme_list.key?("HTTP"),generic.component,generic.default_port,generic.use_registry,generic.use_proxy?("example.invalid",nil,80,".invalid")]
u.register_scheme("DEMO",generic)
p u.parse("demo:/example").to_s
p u.join(address,"../new").to_s
[u::RFC2396_Parser.new,u::RFC3986_Parser.new].each do |parser|
  p [parser.inspect.include?("Parser"),parser.parse(address).to_s,parser.extract("see #{address} here"),parser.make_regexp(["https"]).match?(address),parser.regexp.keys.size,parser.unescape(parser.escape("a + b")),parser.split(address),parser.join(address,"next").to_s]
end
p u::RFC2396_PARSER.pattern.keys.size
u.parser = u::RFC3986_PARSER
v = generic.build(scheme: "demo",host: "EXAMPLE.invalid",path: "/one")
v.scheme = "fixture"
v.host = "example.invalid"
v.hostname = "example.invalid"
v.port = 88
v.path = "/a/b"
v.fragment = "section"
v.query = "page=1"
p [v.authority,v.default_port,v.absolute,v.absolute?,v.relative?,v.component,v.hierarchical?,v.select(:port,:host),v.parser.class.name,v.inspect,v.to_str,v.registry,v.opaque,v.hostname]
p [v.absolute?,v.find_proxy({}),v.normalize.to_s,v.coerce("fixture:/local").map(&:to_s)]
w = v.dup
begin
  w.merge!("other") # outcome=BundlerURIInvalidURIError
rescue u::InvalidURIError => err
  p err.message
end
w = v.merge("other")
p [(v + "other").to_s,(w - v).to_s,w.route_from(v).to_s,v.route_to(w).to_s,v.merge("other").to_s,w == v,w.eql?(v),w.hash.class.name]
v.normalize!
opaque = u.parse("urn:sample")
opaque.opaque = "local"
p [opaque.to_s,generic.build2(scheme: "demo",path: "/a b").to_s]
begin
  v.registry = "test" # outcome=BundlerURIInvalidURIError
rescue u::InvalidURIError => e
  p e.message
end
# Empty userinfo exercises URI formatting on an in-memory value.
v.userinfo = ["guest", ""]
v.user = "guest"
v.password = ""
p [v.user,v.userinfo,v.password.empty?,v.decoded_user,v.decoded_password.empty?]
p Bundler::URICredentialsFilter.credential_filtered_string("see https://example.invalid/","https://example.invalid/")
http = u::HTTP.build(host: "example.invalid",path: "/resource",query: "a=1")
p [http.authority,http.origin,http.request_uri]
p u::WS.build(host: "example.invalid",path: "/events").request_uri
ftp = u::FTP.build(host: "example.invalid",path: "files",typecode: "i")
ftp.typecode = "a"
begin
  u::FTP.new2(nil,nil,"example.invalid",21,"/files","i") # outcome=NoMethodError
rescue NoMethodError => err
  raise unless err.name == :split
  p [err.class.name,err.name]
end
p [ftp.path,ftp.to_s,ftp.typecode]
local = u::File.build(path: "/path/to/sample")
p local.to_s
begin
  local.check_userinfo("guest") # outcome=BundlerURIInvalidURIError
rescue u::InvalidURIError => err
  p err.message
end
begin
  local.check_user("guest") # outcome=BundlerURIInvalidURIError
rescue u::InvalidURIError => err
  p err.message
end
begin
  local.check_password("") # outcome=BundlerURIInvalidURIError
rescue u::InvalidURIError => err
  p err.message
end
ldap = u::LDAP.build(host: "example.invalid",dn: "/dc=example")
ldap.dn = "/dc=fixture"
ldap.attributes = "cn"
ldap.scope = "sub"
ldap.filter = "(cn=test)"
ldap.extensions = "x-demo"
p [ldap.dn,ldap.attributes,ldap.scope,ldap.filter,ldap.extensions,ldap.hierarchical?]
mail = u::MailTo.build(to: "one@example.invalid",headers: "subject=Demo")
mail.to = "sample@example.invalid"
mail.headers = "subject=Welcome"
p [mail.to,mail.headers,mail.to_s,mail.to_mailtext,mail.to_rfc822text]
p ftp.merge(u.parse("ftp://example.invalid/next;type=i")).to_s
p [local.set_user("guest"),local.set_password(""),local.to_s]
