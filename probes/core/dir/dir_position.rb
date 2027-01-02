# targets: Dir#pos Dir#pos= Dir#read Dir#rewind Dir#seek Dir#tell
Dir.mkdir("d")
File.write("d/a", "")
d = Dir.new("d")
start = d.tell
first = d.read
second_at = d.pos
second = d.read
p [:different, first != second, start != second_at]
p [:seek, d.seek(second_at).equal?(d), d.read == second]
d.pos = start
p [:restore, d.tell == start, d.read == first]
p [:rewind, d.rewind.equal?(d), d.read == first]
3.times { d.read }
p [:eof, d.read, d.read]
d.close
