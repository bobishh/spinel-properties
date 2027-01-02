# targets: Socket#accept_nonblock Socket#connect_nonblock Socket#ipv6only! TCPServer#accept_nonblock UDPSocket#recvfrom_nonblock UNIXServer#accept_nonblock
require "socket"
# No descriptor creation. Supply the native layer's pending results.
module PendingAccept
  def __accept_nonblock(exception)
    raise IO::EAGAINWaitReadable if exception
    :wait_readable
  end
end
class PendingSocket < Socket
  include PendingAccept
  def __connect_nonblock(addr, exception)
    [addr.ip_port, exception ? :raise : :wait_writable]
  end
  def setsockopt(*options)
    options
  end
end
class PendingDatagram < UDPSocket
  def __recvfrom_nonblock(length, flags, buffer, exception)
    [length, flags, buffer, exception]
  end
end
sock = PendingSocket.allocate
p [sock.ipv6only!, sock.connect_nonblock(Addrinfo.tcp("127.0.0.1", 8000), exception: false)]
[sock, TCPServer.allocate.extend(PendingAccept), UNIXServer.allocate.extend(PendingAccept)].each do |listener|
  p listener.accept_nonblock(exception: false)
  begin
    listener.accept_nonblock
  rescue IO::WaitReadable => e
    p e.class
  end
end
p PendingDatagram.allocate.recvfrom_nonblock(5, 0, +"", exception: false)
