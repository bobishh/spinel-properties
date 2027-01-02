# encoding: UTF-8
# targets: Psych.libyaml_version Psych.parse Psych.parse_stream Psych.parser Psych::Parser#external_encoding= Psych::Parser#handler Psych::Parser#handler= Psych::Parser#mark Psych::Parser#parse
require "psych"
p [:version, Psych.libyaml_version.length]
p [:empty, Psych.parse(""), Psych.parse_stream("").children.length]
doc = Psych.parse("a: 1\n--- 2\n")
p [:first, doc.to_ruby]
parser = Psych.parser
tree = Psych::TreeBuilder.new
parser.handler = tree
parser.external_encoding = Psych::Parser::UTF8
p [:initial, parser.handler.equal?(tree), parser.mark.line]
parser.parse("a: 1\n--- 2\n")
p [:complete, parser.mark.line, tree.root.to_ruby]
begin
  parser.parse("a: [")
  p [:invalid, :accepted]
rescue Psych::SyntaxError => e
  p [:invalid, e.class]
end
