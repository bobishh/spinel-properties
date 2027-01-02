# targets: RDoc.home ErrorHighlight::DefaultFormatter.terminal_width UN.help
ENV["HOME"]=Dir.pwd
ENV["XDG_DATA_HOME"]=Dir.pwd
require "rdoc"
require "error_highlight"
require "un"
require "stringio"
Dir.mkdir(".rdoc")
p File.basename(RDoc.home)
p ErrorHighlight::DefaultFormatter.terminal_width.nil?
out=StringIO.new
UN.help(["mkdir"],output:out)
p out.string.include?("mkdir")
