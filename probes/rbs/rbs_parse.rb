# targets: RBS::DetailedMessageable#detailed_message RBS::Parser._lex RBS::Parser._parse_method_type RBS::Parser._parse_signature RBS::Parser._parse_type RBS::Parser._parse_type_params RBS::Parser.buffer RBS::Parser.lex RBS::Parser.magic_comment RBS::Parser.parse_method_type RBS::Parser.parse_signature RBS::Parser.parse_type RBS::Parser.parse_type_params RBS::Parser::LexResult#buffer RBS::Parser::LexResult#value RBS::Parser::Token#comment? RBS::Parser::Token#location RBS::Parser::Token#type RBS::Parser::Token#value RBS::ParsingError#error_message RBS::ParsingError#location RBS::ParsingError#token_type
require "rbs"
require "json"
require "stringio"
text = "# resolve-type-names: true\nclass Box[A]\nend\n"
b = RBS::Parser.buffer(text)
p [:signature, RBS::Parser.magic_comment(b).value, RBS::Parser.parse_signature(text).last.map { |d| d.name.to_s }]
p [:low, RBS::Parser._parse_signature(b, 27, b.last_position).last.map { |d| d.name.to_s }]
p [:type, RBS::Parser.parse_type("String?").to_s, RBS::Parser._parse_type(RBS::Parser.buffer("A?"), 0, 2, [:A], true).to_s]
p [:method, RBS::Parser.parse_method_type("() -> void").to_s, RBS::Parser._parse_method_type(RBS::Parser.buffer("() -> A"), 0, 7, [:A], true).to_s]
p [:params, RBS::Parser.parse_type_params("[A, B]").map(&:name), RBS::Parser._parse_type_params(RBS::Parser.buffer("[X]"), 0, 3, true).map(&:name)]
tokens = RBS::Parser.lex(text)
p [:tokens, tokens.buffer.content, RBS::Parser._lex(b, b.last_position).size]
tokens.value.each { |t| p [:token, t.type, t.value, t.comment?, t.location.start_line] }
begin
  p [:invalid, RBS::Parser.parse_type("Array[").to_s]
rescue RBS::ParsingError => e
  p [:invalid, e.class, e.error_message, e.token_type, e.location.start_pos, e.detailed_message(highlight: false)]
end
