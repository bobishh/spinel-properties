# targets: Ripper.dedent_string Ripper.lex Ripper.lex_state_name Ripper.parse Ripper.sexp Ripper.sexp_raw Ripper.tokenize
require "ripper"
["", "x = 1\n", "a +", "# nl\n:abc"].each do |text|
  p [Ripper.parse(text), Ripper.sexp(text), Ripper.sexp_raw(text)]
  p [Ripper.tokenize(text), Ripper.lex(text).map{|pos,type,tok,state|[pos,type,tok,Ripper.lex_state_name(state)]}]
end
line=+"\t  a"
p [Ripper.dedent_string(line,8),line]
