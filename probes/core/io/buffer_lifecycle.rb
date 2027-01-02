# targets: IO::Buffer#locked IO::Buffer#locked? IO::Buffer#resize IO::Buffer#transfer IO::Buffer#free
b = IO::Buffer.new(3)
b.set_string("abc")
begin
  b.locked do |x|
    p [:during, x.equal?(b), b.locked?]
    raise "exit"
  end
rescue RuntimeError => e
  p [:after, e.message, b.locked?]
end
b.resize(5)
p [:extend, b.get_string.bytes]
b.resize(2)
owned = b.transfer
p [:transfer, owned.size, owned.get_string]
p [:free, owned.free.nil?]
