# targets: IO#sysread IO#sysseek IO#syswrite IO#pread IO#pwrite IO#advise
File.open("data", "w+b") do |io|
  p [:write, io.syswrite("abc"), io.sysseek(1), io.sysread(1)]
  p [:pread, io.pread(2, 0), io.tell]
  p [:pwrite, io.pwrite("y", 1), io.tell, io.pread(5, 0)]
  p [:advice, io.advise(:sequential), io.sysread(4)]
  begin
    io.sysread(1)
  rescue EOFError => e
    p [:end, e.class]
  end
end
