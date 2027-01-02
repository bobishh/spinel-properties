# targets: IO#read IO#readpartial IO#eof IO#eof? IO#rewind IO#seek IO#tell
File.write("x", "abc")
File.open("x") do |io|
  buf = +"old"
  p [:zero, io.read(0, buf).equal?(buf), buf, io.tell]
  p [:prefix, io.readpartial(2), io.tell, io.eof]
  p [:suffix, io.read(8), io.eof?, io.read(1), io.read(0), io.read]
  begin
    io.readpartial(1)
  rescue EOFError => e
    p [:end, e.class]
  end
  p [:back, io.seek(-1, IO::SEEK_END), io.tell, io.read]
  p [:repeat, io.rewind, io.read]
end
