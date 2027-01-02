# targets: Socket.pair Socket.socketpair UNIXSocket.pair UNIXSocket.socketpair BasicSocket#getpeername BasicSocket#getsockname BasicSocket#local_address BasicSocket#remote_address BasicSocket#connect_address BasicSocket#recv BasicSocket#recv_nonblock BasicSocket#recvmsg BasicSocket#recvmsg_nonblock BasicSocket#send BasicSocket#sendmsg BasicSocket#sendmsg_nonblock BasicSocket#getsockopt BasicSocket#setsockopt BasicSocket#shutdown BasicSocket#close_read BasicSocket#close_write BasicSocket#do_not_reverse_lookup BasicSocket#do_not_reverse_lookup= Socket#recvfrom Socket#recvfrom_nonblock UNIXSocket#path UNIXSocket#addr UNIXSocket#peeraddr UNIXSocket#recvfrom
require "socket"

Socket.pair(:UNIX, :STREAM, 0) do |a, b|
  a.do_not_reverse_lookup = false
  p [:lookup, a.do_not_reverse_lookup, b.do_not_reverse_lookup]
  a.do_not_reverse_lookup = true
  p [:names, a.getpeername == b.getsockname, a.local_address.unix?, b.remote_address.unix?]
  begin
    a.connect_address
  rescue SocketError => e
    p [:unnamed, e.class]
  end
  p [:type, a.getsockopt(:SOCKET, :TYPE).int == Socket::SOCK_STREAM]
  p [:flags, a.setsockopt(:SOCKET, :KEEPALIVE, true), a.getsockopt(:SOCKET, :KEEPALIVE).bool]
  p [:empty, b.recv_nonblock(8, exception: false)]
  p [:stream, a.send("ab\0cd", 0), b.recv(2), b.recv_nonblock(8)]
  p [:half_close, a.shutdown(Socket::SHUT_WR), b.recv_nonblock(1, exception: false)]
end

Socket.socketpair(:UNIX, :DGRAM, 0) do |a, b|
  p [:empty, b.recvfrom_nonblock(8, exception: false), b.recvmsg_nonblock(8, exception: false)]
  p [:packet, a.sendmsg("one"), b.recvmsg(8).first]
  p [:nonblock, a.sendmsg_nonblock("two"), b.recvmsg_nonblock(8).first]
  p [:from, a.send("three", 0), b.recvfrom(8).first]
  p [:short, a.send("four", 0), b.recvfrom_nonblock(2).first]
end

UNIXSocket.pair do |a, b|
  p [:unix, a.path, a.addr, b.peeraddr]
  p [:data, a.send("hello", 0), b.recvfrom(5).first]
  p [:close, a.close_write, b.close_read, a.closed?, b.closed?]
end
pair = UNIXSocket.socketpair { |a, b| [a, b] }
p [:closed, pair.map(&:closed?)]
