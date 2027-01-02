# targets: IO#getbyte IO#getc IO#readchar IO#readbyte IO#ungetbyte IO#ungetc
File.write("data", "é!")
File.open("data", "r:UTF-8") do |io|
  p [:first, io.getc, io.ungetc("Ω"), io.readchar]
  p [:byte, io.getbyte, io.ungetbyte(0), io.readbyte]
  p [:end, io.getc, io.getbyte]
  begin
    io.readchar
  rescue EOFError => e
    p [:char, e.class]
  end
  begin
    io.readbyte
  rescue EOFError => e
    p [:byte, e.class]
  end
end
