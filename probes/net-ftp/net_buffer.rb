# targets: Net::BufferedIO#<< Net::BufferedIO#close Net::BufferedIO#closed? Net::BufferedIO#continue_timeout Net::BufferedIO#continue_timeout= Net::BufferedIO#debug_output Net::BufferedIO#debug_output= Net::BufferedIO#eof? Net::BufferedIO#inspect Net::BufferedIO#io Net::BufferedIO#read Net::BufferedIO#read_all Net::BufferedIO#read_timeout Net::BufferedIO#read_timeout= Net::BufferedIO#readline Net::BufferedIO#readuntil Net::BufferedIO#write Net::BufferedIO#write_timeout Net::BufferedIO#write_timeout= Net::BufferedIO#writeline
require "net/ftp"
require "stringio"
src = StringIO.new("abc|def\r\nxyz")
b = Net::BufferedIO.new(src)
b.read_timeout = 1
b.write_timeout = 2
b.continue_timeout = 3
log = StringIO.new
b.debug_output = log
p [:state, b.read_timeout, b.write_timeout, b.continue_timeout, b.debug_output == log, b.inspect.include?("StringIO"), b.io == src]
p [:read, b.read(0), b.read(1), b.readuntil("|"), b.readline, b.read_all, b.eof?]
begin
  b.read(1)
rescue EOFError => e
  p [:past, e.class]
end
p [:close, b.closed?, b.close, b.closed?]
dest = StringIO.new
out = Net::BufferedIO.new(dest)
out << "A"
p [:write, out.write("BC"), out.writeline("D"), dest.string]
