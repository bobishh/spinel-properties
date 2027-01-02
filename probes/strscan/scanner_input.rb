# targets: StringScanner#<< StringScanner#string StringScanner#string= StringScanner#scan_byte
require "strscan"
input = +"é"
s = StringScanner.new(input)
p [:shared, s.string.equal?(input), (s << "\0").equal?(s), input.bytes]
4.times do
  p [:byte, s.scan_byte, s.pos, s.matched&.bytes, s.rest.bytes]
end
s.string = "abc"
p [:replace, s.string, s.pos, s.matched, s.scan_byte]
begin
  p [:frozen, (s << "d").string]
rescue FrozenError => e
  p [:frozen, e.class, s.string, s.pos]
end
