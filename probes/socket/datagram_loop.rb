# targets: Socket.udp_server_loop_on
require "socket"
Socket.pair(:UNIX, :DGRAM, 0) do |a, b|
  raise "incomplete datagram" unless a.send("hello", 0) == 5
  raise "missing datagram" unless IO.select([b], nil, nil, 0)
  result = Socket.udp_server_loop_on([b]) do |message, source|
    p [:read, message, source.class, source.local_address.unix?]
    break :received
  end
  p [:finished, result, b.recv_nonblock(8, exception: false)]
end
