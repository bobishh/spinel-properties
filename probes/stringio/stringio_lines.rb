# targets: StringIO#each StringIO#each_codepoint StringIO#eof
require "stringio"
["", "a\r\nb\n", "é\0a", "last"].each do |data|
  io = StringIO.new(data)
  rows = []
  p [:initial, data.bytes, io.eof]
  returned = io.each(chomp: true) { |line| rows << line }
  p [:rows, rows, io.eof, returned.equal?(io), io.pos]
  io.rewind
  codes = []
  returned = io.each_codepoint { |point| codes << point }
  p [:codepoints, codes, io.eof, returned.equal?(io), io.pos]
end
begin
  StringIO.new("x").each(0) { |v| p [:unexpected, v]; break }
rescue ArgumentError => e
  p [:limit, e.class]
end
