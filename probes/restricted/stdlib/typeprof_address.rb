# targets: TypeProf::LSP::Server.start_socket
require "socket"
require "typeprof"
# A local transport fixture rejects the address before any server starts.
def Socket.tcp_server_sockets(host, port)
  p [host, port]
  raise Errno::EADDRINUSE
end
begin
  TypeProf::LSP::Server.start_socket({})
rescue Errno::EADDRINUSE => e
  p e.class
end
