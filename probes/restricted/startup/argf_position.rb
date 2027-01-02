# targets: ARGF.argv ARGF.filename ARGF.path ARGF.file ARGF.fileno ARGF.to_i ARGF.to_io ARGF.to_s ARGF.inspect ARGF.gets ARGF.lineno ARGF.lineno= ARGF.tell ARGF.pos ARGF.pos= ARGF.seek ARGF.rewind ARGF.eof ARGF.eof? ARGF.skip ARGF.close ARGF.closed?
File.write("first", "ab\ncd\n")
File.write("second", "ef\n")
ARGV.replace(["first", "second"])
p [:arguments, ARGF.argv.equal?(ARGV), ARGF.argv.dup, ARGF.to_s, ARGF.inspect]
p [:file, ARGF.filename, ARGF.path, ARGF.file.equal?(ARGF.to_io), ARGF.fileno == ARGF.to_i]
p [:line, ARGF.gets, ARGF.lineno, ARGF.tell, ARGF.pos]
ARGF.lineno = 8
p [:end, ARGF.gets, ARGF.lineno, ARGF.eof, ARGF.eof?]
ARGF.pos = 1
p [:moved, ARGF.tell, ARGF.seek(2), ARGF.tell, ARGF.rewind, ARGF.pos]
ARGF.skip
p [:next, ARGF.filename, ARGF.gets]
ARGF.close
p [:closed, ARGF.closed?]
