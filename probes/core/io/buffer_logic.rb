# targets: IO::Buffer#& IO::Buffer#| IO::Buffer#^ IO::Buffer#~ IO::Buffer#<=> IO::Buffer#and! IO::Buffer#or! IO::Buffer#xor! IO::Buffer#not!
a = IO::Buffer.for("\x0F\xF0\x55".freeze)
mask = IO::Buffer.for("\x33".freeze)
p [:compare, a <=> mask, a <=> a, mask <=> a]
p [:bytes, (a & mask).get_string.bytes, (a | mask).get_string.bytes, (a ^ mask).get_string.bytes, (~a).get_string.bytes]
b = a.dup
p [:and, b.and!(mask).equal?(b), b.get_string.bytes]
p [:or, b.or!(mask).equal?(b), b.get_string.bytes]
p [:xor, b.xor!(mask).equal?(b), b.get_string.bytes]
p [:invert, b.not!.equal?(b), b.get_string.bytes, a.get_string.bytes]
