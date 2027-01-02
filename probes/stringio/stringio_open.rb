# targets: StringIO.open StringIO#close StringIO#closed? StringIO#reopen
require "stringio"
io = StringIO.open(+"abc")
p [:initial, io.closed?, io.read(1), io.pos]
p [:close, io.close, io.closed?, io.close]
begin
  p [:closed_read, io.read]
rescue IOError => e
  p [:closed_read, e.class]
end
p [:reopen, io.reopen("pq", "r").equal?(io), io.closed?, io.pos, io.read]
out = StringIO.open(+"example") { |f| f }
p [:after_block, out.closed?, out.string]
