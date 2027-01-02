# targets: Prism.lex_compat Prism.lex_ripper
require "prism"
["", "a = 1\n", "f(:x) # note\n"].each do |code|
  compat = Prism.lex_compat(code).value.map { |token| [token[0], token[1], token[2]] }
  ripper = Prism.lex_ripper(code).map { |token| [token[0], token[1], token[2]] }
  p [:lex, code, compat, ripper]
end
