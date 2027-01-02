# targets: Ripper#column Ripper#debug_output Ripper#debug_output= Ripper#encoding Ripper#end_seen? Ripper#error? Ripper#filename Ripper#lineno Ripper#parse Ripper#state Ripper#token Ripper#yydebug Ripper#yydebug= Ripper::SexpBuilder#error
require "ripper"
require "stringio"
["1 +", "x\n__END__\nother"].each do |text|
  parser=Ripper.new(text, "local", 6)
  out=StringIO.new
  parser.debug_output=out
  parser.yydebug=false
  p [parser.filename, parser.lineno, parser.column, parser.yydebug, parser.debug_output.equal?(out)]
  p [parser.parse,parser.error?,parser.end_seen?,parser.encoding.name,parser.token,parser.state]
  b=Ripper::SexpBuilder.new(text)
  b.parse
  p b.error
end
