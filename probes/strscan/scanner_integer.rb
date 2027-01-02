# targets: StringScanner#scan_integer
require "strscan"
["", "-", "+11x", "-0xA!", "0XFF", "0x", "19_2", "f0"].each do |source|
  s = StringScanner.new(source)
  p [:decimal, source, s.scan_integer, s.matched, s.pos]
  s.reset
  p [:hex, source, s.scan_integer(base: 16), s.matched, s.pos]
end
s = StringScanner.new("10")
begin
  p [:unsupported_base, s.scan_integer(base: 8)]
rescue ArgumentError => e
  p [:unsupported_base, e.class, s.pos]
end
