# targets: StringIO#binmode StringIO#external_encoding StringIO#internal_encoding StringIO#set_encoding StringIO#set_encoding_by_bom
require "stringio"
io = StringIO.new(+"é")
p [:initial, io.external_encoding, io.internal_encoding]
p [:binary, io.binmode.equal?(io), io.external_encoding, io.string.encoding]
p [:set, io.set_encoding("UTF-8").equal?(io), io.external_encoding, io.internal_encoding, io.string.encoding]
["", "\xEF\xBB", "\xEF\xBB\xBFx", "x\xEF\xBB\xBF"].each do |data|
  stream = StringIO.new(data.b)
  p [:bom, data.bytes, stream.set_encoding_by_bom, stream.pos, stream.external_encoding, stream.read.bytes]
end
begin
  p [:invalid, io.set_encoding(1).external_encoding]
rescue TypeError => e
  p [:invalid, e.class, io.external_encoding]
end
