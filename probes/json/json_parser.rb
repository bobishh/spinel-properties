# targets: JSON::Ext::Parser#parse JSON::Ext::Parser#source JSON::Ext::Parser.parse JSON::Ext::ParserConfig#parse JSON::ParserOptions.prepare
require "json"
text = '{"a":[1,null,true]}'
options = JSON::ParserOptions.prepare({symbolize_names: true, create_additions: false})
parser = JSON::Ext::Parser.new(text, options)
p [:parse, parser.source == text, parser.parse, JSON::Ext::Parser.parse(text, options)]
c = JSON::Ext::ParserConfig.new(options)
p [:second, c.parse("[false]"), c.parse(text)]
begin
  c.parse("[")
rescue JSON::ParserError => e
  p [:bad, e.class]
end
