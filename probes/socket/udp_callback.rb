# targets: Socket::UDPSource#inspect Socket::UDPSource#local_address Socket::UDPSource#remote_address Socket::UDPSource#reply Socket.udp_server_recv
require "socket"

class MemoryDatagram
  attr_reader :local_address, :replies

  def initialize(local, remote, message)
    @local_address = local
    @remote = remote
    @message = message
    @replies = []
  end

  def recvmsg_nonblock(exception:)
    return :wait_readable unless @message
    [@message, @remote, 0]
  end

  def send(data, flags, destination)
    @replies << [data, flags, destination.ip_unpack]
    data.bytesize
  end
end

numeric = Socket::AI_NUMERICHOST | Socket::AI_NUMERICSERV
local = Addrinfo.getaddrinfo("192.0.2.10", 4321, :INET, :DGRAM, 0, numeric).first
remote = Addrinfo.getaddrinfo("192.0.2.11", 4322, :INET, :DGRAM, 0, numeric).first
pending = MemoryDatagram.new(local, remote, nil)
ready = MemoryDatagram.new(local, remote, "hello")
Socket.udp_server_recv([pending, ready]) do |message, source|
  p [:received, message, source.inspect, source.local_address.ip_unpack, source.remote_address.ip_unpack]
  p [:length, source.reply("echo " + message)]
end
p [:replies, pending.replies, ready.replies]
