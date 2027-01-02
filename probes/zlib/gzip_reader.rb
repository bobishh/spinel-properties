# targets: Zlib::GzipReader#each Zlib::GzipReader#each_byte Zlib::GzipReader#each_char Zlib::GzipReader#each_line Zlib::GzipReader#eof Zlib::GzipReader#eof? Zlib::GzipReader#external_encoding Zlib::GzipReader#getbyte Zlib::GzipReader#getc Zlib::GzipReader#gets Zlib::GzipReader#lineno Zlib::GzipReader#lineno= Zlib::GzipReader#pos Zlib::GzipReader#read Zlib::GzipReader#readbyte Zlib::GzipReader#readchar Zlib::GzipReader#readline Zlib::GzipReader#readlines Zlib::GzipReader#readpartial Zlib::GzipReader#rewind Zlib::GzipReader#tell Zlib::GzipReader#ungetbyte Zlib::GzipReader#ungetc Zlib::GzipReader#unused Zlib::GzipReader.zcat Zlib::GzipReader.open
require "zlib"
require "stringio"
bytes = Zlib.gzip("a\nbc")
File.binwrite("data.gz", bytes)
Zlib::GzipReader.open("data.gz") do |g|
  p [:line, g.lineno, g.readline, g.gets, g.eof?, g.eof, g.unused]
  g.rewind
  g.lineno = 3
  p [:first, g.getbyte, g.ungetbyte(0), g.readbyte, g.getc, g.ungetc("x"), g.readchar]
  p [:read, g.lineno, g.pos, g.tell, g.external_encoding, g.readpartial(2), g.read]
  begin
    g.readchar
  rescue EOFError => e
    p [:end, e.class]
  end
  g.rewind
  p [:lines, g.readlines]
  g.rewind
  p [:each, g.each.to_a]
  g.rewind
  p [:lines, g.each_line.to_a]
  g.rewind
  p [:bytes, g.each_byte.to_a]
  g.rewind
  p [:chars, g.each_char.to_a]
end
p [:joined, Zlib::GzipReader.zcat(StringIO.new(bytes + bytes))]
