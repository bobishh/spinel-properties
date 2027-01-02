# targets: Prism.lex Prism.parse_lex Prism::LexResult#deconstruct_keys Prism::LexResult#value Prism::ParseLexResult#deconstruct_keys Prism::ParseLexResult#value Prism::Token#== Prism::Token#deconstruct_keys Prism::Token#deep_freeze Prism::Token#inspect Prism::Token#location Prism::Token#pretty_print Prism::Token#type Prism::Token#value
require "prism"
require "pp"
["", "n = 1", "é = # missing\n"].each do |code|
  lexed = Prism.lex(code)
  mixed = Prism.parse_lex(code)
  p [:lex, code, lexed.deconstruct_keys(nil).keys, mixed.deconstruct_keys(nil).keys, mixed.value.first.type]
  lexed.value.each_with_index do |pair, i|
    token = pair.first
    p [:token, token.type, token.value, token.location.slice, token.inspect.gsub(/:0x[0-9a-f]+/, ":address"), token == mixed.value.last[i].first, token.deconstruct_keys(nil).keys]
  end
end
token = Prism.lex("a").value.first.first
out = +""
q = PP.new(out)
token.pretty_print(q)
q.flush
token.deep_freeze
p [:frozen, out, token.frozen?, token.value.frozen?]
