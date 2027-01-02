# targets: URI::RFC2396_Parser#escape URI::RFC2396_Parser#extract URI::RFC2396_Parser#inspect URI::RFC2396_Parser#join URI::RFC2396_Parser#make_regexp URI::RFC2396_Parser#parse URI::RFC2396_Parser#pattern URI::RFC2396_Parser#regexp URI::RFC2396_Parser#split URI::RFC2396_Parser#unescape URI::RFC3986_Parser#escape URI::RFC3986_Parser#extract URI::RFC3986_Parser#inspect URI::RFC3986_Parser#join URI::RFC3986_Parser#make_regexp URI::RFC3986_Parser#parse URI::RFC3986_Parser#regexp URI::RFC3986_Parser#split URI::RFC3986_Parser#unescape
require "uri"
a = URI::RFC2396_Parser.new
p [:pattern, a.pattern.key?(:SCHEME)]
[a, URI::RFC3986_Parser.new].each do |parser|
  text = "http://example.invalid/a?q=b#c"
  p [:parser, parser.inspect.include?("Parser"), parser.regexp.key?(:SCHEME)]
  p [:parse, parser.parse(text).to_s, parser.split(text), parser.join(text, "x").to_s]
  p [:match, parser.make_regexp(["http"]).match?(text), parser.extract("go " + text)]
  p [:encode, parser.escape("a b"), parser.unescape("a%20b")]
end
