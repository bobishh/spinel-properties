# targets: String#each_byte String#each_char String#upto
["", "é\0!", "\xFF".b].each do |s|
  bytes = []
  chars = []
  by_byte = s.each_byte { |b| bytes << b }
  by_char = s.each_char { |c| chars << c.bytes }
  p [:walk, s.bytes, bytes, chars, by_byte.equal?(s), by_char.equal?(s)]
end
["09", "az", "b", "z"].each do |start|
  finish = start == "09" ? "11" : "bb"
  values = []
  returned = start.upto(finish, true) { |v| values << v; break :limit if values.size >= 4 }
  p [:exclusive, start, finish, values, returned]
end
p [:inclusive, "9".upto("11").to_a, "z".upto("a").to_a]
begin
  p [:invalid_finish, "a".upto(nil) { |x| p [:unexpected, x] }]
rescue TypeError => e
  p [:invalid_finish, e.class]
end
