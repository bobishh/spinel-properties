# targets: Socket.pack_sockaddr_in Socket.pack_sockaddr_un Socket.sockaddr_in Socket.sockaddr_un Socket.unpack_sockaddr_in Socket.unpack_sockaddr_un
require "socket"
[0,65535].each do |port|
  bytes = Socket.pack_sockaddr_in(port, "192.0.2.1")
  p [:inet, bytes == Socket.sockaddr_in(port, "192.0.2.1"), Socket.unpack_sockaddr_in(bytes)]
end
local = Socket.pack_sockaddr_un("local.sock")
p [:unix, local == Socket.sockaddr_un("local.sock"), Socket.unpack_sockaddr_un(local)]
