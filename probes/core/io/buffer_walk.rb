# targets: IO::Buffer#each IO::Buffer#each_byte IO::Buffer#values
b = IO::Buffer.for("abcde".freeze)
seen = []
b.each(:U16) { |offset, value| seen << [offset, value] }
p [:odd, seen, b.values(:U16), b.values(:u16, 1, 2)]
bytes = []
b.each_byte(1, 3) { |x| bytes << x }
p [:middle, bytes, b.values(:U8, 5)]
begin
  b.values(:U8, 6)
rescue ArgumentError => e
  p [:past, e.class]
end
