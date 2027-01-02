# targets: Psych::SyntaxError#column Psych::SyntaxError#context Psych::SyntaxError#file Psych::SyntaxError#line Psych::SyntaxError#offset Psych::SyntaxError#problem
require "psych"
begin
 Psych.parse("a: [\n",filename:"inline.yml")
rescue Psych::SyntaxError => e
 p [e.file,e.line,e.column,e.context,e.problem,e.offset]
end
