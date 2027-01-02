# targets: IO::Buffer.size_of IO::Buffer#get_value IO::Buffer#set_value IO::Buffer#get_values IO::Buffer#set_values
types = [:U8, :u16, :U16]
b = IO::Buffer.new(IO::Buffer.size_of(types))
p [:pack, b.set_values(types, 0, [127, 258, 258]), b.get_string.bytes]
p [:unpack, b.get_values(types, 0), b.get_values([], 5)]
p [:last, b.set_value(:U8, 4, 255), b.get_value(:U16, 3)]
begin
  b.get_value(:U16, 4)
rescue ArgumentError => e
  p [:past, e.class]
end
