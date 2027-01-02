# targets: IO#close IO#closed? IO#inspect IO#path IO#to_path IO#to_io IO#pid IO#isatty IO#tty? IO#stat IO#fileno IO#to_i IO.try_convert
File.write("file", "")
io = File.open("file")
p [:open, io.path, io.to_path, io.inspect, io.stat.file?, io.closed?]
p [:identity, io.to_io.equal?(io), io.to_i == io.fileno, IO.try_convert(io).equal?(io), IO.try_convert("file")]
p [:terminal, io.pid, io.tty?, io.isatty]
p [:close, io.close, io.closed?, io.inspect, io.close]
begin
  io.fileno
rescue IOError => e
  p [:closed, e.class]
end
