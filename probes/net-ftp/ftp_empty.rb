# targets: Net::FTP::NullSocket#close Net::FTP::NullSocket#closed? Net::FTP::NullSocket#method_missing Net::FTP::NullSocket#read_timeout=
require "net/ftp"
s = Net::FTP::NullSocket.new
s.read_timeout = 1
p [:closed, s.closed?, s.close, s.closed?]
begin
  s.read
rescue Net::FTPConnectionError => e
  p [:offline, e.class]
end
