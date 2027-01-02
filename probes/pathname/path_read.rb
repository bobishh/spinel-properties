# targets: Pathname#open Pathname#read Pathname#readlines Pathname#each_line Pathname#write Pathname#binwrite Pathname#binread Pathname#truncate
require "pathname"
x = Pathname.new("record")
p [:written, x.write("a\n\nb")]
p [:read, x.read(2, 1), x.readlines(chomp: true)]
lines = []
x.each_line("") { |s| lines << s }
p [:paragraph, lines, x.open("r") { |f| f.read(0) }]
p [:overwrite, x.binwrite("\x00\xff", 1), x.binread.bytes]
p [:eof, x.binread(2, 4), x.binread(0, 4)]
p [:truncate, x.truncate(0), x.read]
