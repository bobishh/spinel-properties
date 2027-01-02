# targets: IO::Buffer.map
File.binwrite("data", "1234")
File.open("data", "rb") do |f|
  p [:prefix, f.read(1)]
  b = IO::Buffer.map(f, 4, 0, IO::Buffer::READONLY)
  p [:map, b.mapped?, b.readonly?, b.get_string, b.get_string(4, 0), f.tell]
  b.free
end
