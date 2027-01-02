# targets: Ripper::Lexer::State#& Ripper::Lexer::State#== Ripper::Lexer::State#[] Ripper::Lexer::State#allbits? Ripper::Lexer::State#anybits? Ripper::Lexer::State#inspect Ripper::Lexer::State#nobits? Ripper::Lexer::State#pretty_print Ripper::Lexer::State#to_i Ripper::Lexer::State#to_int Ripper::Lexer::State#to_s Ripper::Lexer::State#|
require "ripper"
require "pp"
state=Ripper::Lexer.new("x").scan.first.state
p [state.to_i,state.to_int,state.inspect,state.to_s,state==state.to_i]
[0,1,255].each do |mask|
  p [state & mask,state | mask,state[mask],state.allbits?(mask),state.anybits?(mask),state.nobits?(mask)]
end
buf=+""
state.pretty_print(PP.new(buf))
p buf
