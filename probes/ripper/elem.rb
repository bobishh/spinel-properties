# targets: Ripper::Lexer::Elem#[] Ripper::Lexer::Elem#event Ripper::Lexer::Elem#event= Ripper::Lexer::Elem#inspect Ripper::Lexer::Elem#message Ripper::Lexer::Elem#message= Ripper::Lexer::Elem#pos Ripper::Lexer::Elem#pos= Ripper::Lexer::Elem#pretty_print Ripper::Lexer::Elem#state Ripper::Lexer::Elem#state= Ripper::Lexer::Elem#to_a Ripper::Lexer::Elem#to_s Ripper::Lexer::Elem#tok Ripper::Lexer::Elem#tok=
require "ripper"
require "prettyprint"
x=Ripper::Lexer.new("a + 1").scan.first
p [x[0],x.pos,x.event,x.message,x.tok,x.state,x.to_s,x.inspect]
x.event=:on_int
x.pos=[9,1]
x.tok="7"
x.state=Ripper::Lexer.new("7").scan.first.state
x.message="fixed"
p x.to_a
require "pp"
buf=+""
x.pretty_print(PP.new(buf))
p buf
