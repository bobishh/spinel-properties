# targets: Socket.gethostbyaddr Socket.gethostbyname Socket.getservbyname Socket.getservbyport TCPSocket.gethostbyname
require "socket"
# Each argument fails local conversion before resolver dispatch.
def invalid(label)
  p [label, yield]
rescue ArgumentError, RangeError, SocketError, TypeError => e
  p [label, e.class]
end
invalid(:address) { Socket.gethostbyaddr("\x7f\x00\x00\x01".b, :unknown_family) }
invalid(:host) { Socket.gethostbyname("invalid\0host") }
invalid(:tcp) { TCPSocket.gethostbyname("invalid\0host") }
invalid(:name) { Socket.getservbyname("invalid\0service") }
invalid(:port) { Socket.getservbyport(65536) }
