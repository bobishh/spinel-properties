# targets: Tempfile#print Tempfile#printf Tempfile#putc Tempfile#puts Tempfile#<< Tempfile#flush Tempfile#pos Tempfile#tell Tempfile#gets Tempfile#lineno Tempfile#lineno= Tempfile#readline Tempfile#readlines Tempfile#eof? Tempfile#eof Tempfile#pos= Tempfile#readbyte Tempfile#readchar Tempfile#ungetbyte Tempfile#getbyte Tempfile#ungetc Tempfile#getc Tempfile#seek Tempfile#each Tempfile#each_line Tempfile#each_char Tempfile#each_byte Tempfile#each_codepoint Tempfile#readpartial Tempfile#read Tempfile#truncate Tempfile#reopen
require "tempfile"
file = Tempfile.new("lines", ".")
begin
  file.print "a"
  file.printf "%02d", 3
  file.putc "!"
  file.puts "", "row"
  file << "last"
  file.flush
  p [file.pos, file.tell, file.rewind]
  p [file.gets, file.lineno]
  file.lineno = 5
  p [file.readline, file.lineno, file.readlines, file.eof?, file.eof]
  file.pos = 1
  p [file.readbyte, file.readchar]
  file.ungetbyte(120)
  p file.getbyte
  file.ungetc("Z")
  p file.getc
  file.seek(0)
  p file.each.to_a
  file.rewind
  p file.each_line(chomp: true).to_a
  file.rewind
  p file.each_char.to_a
  file.rewind
  p file.each_byte.to_a
  file.rewind
  p file.each_codepoint.to_a
  file.rewind
  p [file.readpartial(3), file.read(2), file.read]
  p file.truncate(4)
  file.rewind
  p file.read
  file.reopen(file.path, "w+")
  p file.write("abc")
  file.rewind
  p file.read
ensure
  file.close!
end
