# targets: String#bytesize String#chr String#empty? String#getbyte String#length String#size String#[]
["", "a\0b", "é界", "e\u0301", "\xFF".b].each do |s|
  p [:dimensions, s.bytes, s.bytesize, s.length, s.size, s.empty?, s.chr.bytes]
  [-s.bytesize - 1, -s.length, -1, 0, 1, s.length, s.bytesize].each do |i|
    p [:offset, i, s.getbyte(i), s[i]&.bytes, s[i, 0]&.bytes, s[i, 2]&.bytes]
  end
end
begin
  p [:invalid_index, "abc".getbyte(nil)]
rescue TypeError => e
  p [:invalid_index, e.class]
end
