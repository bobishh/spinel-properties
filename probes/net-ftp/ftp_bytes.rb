# targets: Net::FTP::BufferedSocket#gets Net::FTP::BufferedSocket#readline Net::FTP::BufferedSocket#read
require "net/ftp"
require "stringio"
s = Net::FTP::BufferedSocket.new(StringIO.new("abc\nlast"))
p [:bytes, s.read(1), s.readline, s.gets, s.gets, s.read(2)]
begin
  s.readline
rescue EOFError => e
  p [:eof, e.class]
end
