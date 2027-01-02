# targets: BasicSocket#getpeereid BasicSocket.for_fd IPSocket#addr IPSocket#inspect IPSocket#peeraddr IPSocket#recvfrom Socket#accept Socket#bind Socket#connect Socket#listen Socket#sysaccept TCPServer#accept TCPServer#listen TCPServer#sysaccept UDPSocket#original_resolv_bind UDPSocket#original_resolv_connect UDPSocket#original_resolv_send UNIXServer#accept UNIXServer#listen UNIXServer#sysaccept
require "socket"
require "resolv-replace"

# Wrap one end of an anonymous pair without taking ownership. Exercise
# closed-stream guards without binding, listening or reading peer identity.
def closed_pair(kind)
  Socket.pair(:UNIX, :STREAM, 0) do |left, right|
    endpoint = kind.for_fd(left.fileno)
    endpoint.autoclose = false
    endpoint.close
    raise "wrapper not closed" unless endpoint.closed?
    yield endpoint
  end
end
def observe(label)
  p [label, yield]
rescue IOError => e
  p [label, e.class, e.message]
end

closed_pair(BasicSocket) do |socket|
  observe(:peer) { socket.getpeereid }
end
closed_pair(Socket) do |socket|
  observe(:listen) { socket.listen(1) }
  observe(:bind) { socket.bind(Addrinfo.unix("sample")) }
  observe(:connect) { socket.connect(Addrinfo.unix("sample")) }
  observe(:accept) { socket.accept }
  observe(:sysaccept) { socket.sysaccept }
end
closed_pair(UNIXServer) do |local|
  observe(:listen) { local.listen(1) }
  observe(:accept) { local.accept }
  observe(:sysaccept) { local.sysaccept }
end
closed_pair(TCPServer) do |tcp|
  observe(:listen) { tcp.listen(1) }
  observe(:accept) { tcp.accept }
  observe(:sysaccept) { tcp.sysaccept }
end
closed_pair(UDPSocket) do |udp|
  p udp.inspect.include?("closed")
  observe(:addr) { udp.addr(false) }
  observe(:peeraddr) { udp.peeraddr(false) }
  observe(:recv) { udp.recvfrom(1) }
  observe(:bind) { udp.original_resolv_bind("127.0.0.1", 0) }
  observe(:connect) { udp.original_resolv_connect("127.0.0.1", 1) }
  observe(:send) { udp.original_resolv_send("a", 0) }
end
