# targets: IO::Buffer#pread IO::Buffer#pwrite IO::Buffer#read IO::Buffer#write
File.write("data", "abcdef")
File.open("data", "rb") do |f|
  b = IO::Buffer.new(4)
  p [:read, b.read(f, 4), b.get_string]
  p [:short, b.pread(f, 4, 4), b.get_string, f.tell]
  p [:eof, b.pread(f, 6, 1), f.tell]
  File.open("out", "wb") do |out|
    p [:write, b.write(out, 4), out.tell]
    p [:overwrite, b.pwrite(out, 1, 2, 2), out.tell]
  end
  p [:bytes, File.binread("out")]
end
