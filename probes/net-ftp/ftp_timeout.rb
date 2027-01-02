# targets: Net::FTP#ssl_handshake_timeout Net::FTP#ssl_handshake_timeout=
require "net/ftp"

client = Net::FTP.new
p [:initial, client.closed?, client.ssl_handshake_timeout]
client.ssl_handshake_timeout = 2.5
p [:timeout, client.ssl_handshake_timeout, client.closed?]
client.ssl_handshake_timeout = nil
p [:reset, client.ssl_handshake_timeout, client.closed?]
