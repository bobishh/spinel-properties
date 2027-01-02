# targets: URI.const_missing URI.decode_uri_component URI.decode_www_form URI.decode_www_form_component URI.encode_uri_component URI.encode_www_form URI.encode_www_form_component URI.extract URI.for URI.get_encoding URI.join URI.parse URI.parser= URI.regexp URI.register_scheme URI.scheme_list URI.split
require "uri"
["", "a b+c", "é"].each do |s|
  uri = URI.encode_uri_component(s)
  web = URI.encode_www_form_component(s)
  p [:escape, uri, web, URI.decode_uri_component(uri), URI.decode_www_form_component(web)]
end
form = URI.encode_www_form({"x"=>["a", "b"],"y"=>nil})
p [:form, form, URI.decode_www_form(form), URI.get_encoding("UTF-8")]
s = "http://example.invalid/a"
p [:parse, URI.parse(s).host, URI.split(s), URI.join(s, "b").path, URI.for(*URI.split(s)).class]
p [:match, URI.regexp(["http"]).match?(s), URI.extract("see " + s)]
URI.register_scheme("LOCAL", URI::Generic)
p [:custom, URI.scheme_list["LOCAL"], URI.const_missing(:REGEXP) == URI::RFC2396_REGEXP]
URI.parser = URI::RFC3986_PARSER
begin
  URI.parse("bad path")
rescue URI::InvalidURIError => e
  p [:invalid, e.class]
end
