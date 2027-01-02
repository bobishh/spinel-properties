# targets: Ripper::Lexer#errors Ripper::Lexer#lex Ripper::Lexer#parse Ripper::Lexer#scan Ripper::Lexer#tokenize
require "ripper"
["a", "1 +", ""].each do |text|
  lexer=Ripper::Lexer.new(text)
  p [lexer.scan.map(&:to_a),lexer.errors.map(&:to_a)]
  p [Ripper::Lexer.new(text).lex,Ripper::Lexer.new(text).parse.map(&:to_a),Ripper::Lexer.new(text).tokenize]
end
