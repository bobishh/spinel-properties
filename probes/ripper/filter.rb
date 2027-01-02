# targets: Ripper::Filter#column Ripper::Filter#filename Ripper::Filter#lineno Ripper::Filter#parse Ripper::Filter#state
require "ripper"
filter=Ripper::Filter.new("a + 2\n", "file.rb", 3)
p [filter.filename,filter.parse(:output),filter.column,filter.lineno,filter.state]
