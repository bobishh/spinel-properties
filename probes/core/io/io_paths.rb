# targets: IO.binread IO.binwrite IO.foreach IO.read IO.readlines IO.write IO.copy_stream
p [:empty, IO.write("f", ""), IO.read("f"), IO.readlines("f")]
p [:write, IO.write("f", "ab\ncd\n"), IO.read("f", 2, 1)]
lines = []
IO.foreach("f", chomp: true) { |s| lines << s }
p [:lines, lines, IO.readlines("f", "b")]
p [:copy, IO.copy_stream("f", "g", 3, 1), IO.binread("g")]
p [:overwrite, IO.binwrite("g", "\xFF", 1), IO.binread("g").bytes, IO.binread("g", 1, 3)]
begin
  IO.read("missing")
rescue Errno::ENOENT => e
  p [:missing, e.class]
end
