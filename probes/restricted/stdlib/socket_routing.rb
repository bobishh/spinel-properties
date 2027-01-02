# targets: Addrinfo#bind Addrinfo#connect Addrinfo#connect_from Addrinfo#connect_to Addrinfo#listen Socket.accept_loop Socket.tcp Socket.tcp_server_loop Socket.tcp_server_sockets Socket.udp_server_loop Socket.udp_server_sockets Socket.unix Socket.unix_server_loop Socket.unix_server_socket
require "socket"
require "tmpdir"
# Numeric Addrinfo objects describe endpoints. A recorder replaces every socket.
class LocalEndpoint
  attr_reader :events, :local_address
  def initialize
    @events = []
  end
  def bind(address)
    @local_address = address
    @events << :bind
  end
  def listen(count)
    @events << [:listen, count]
  end
  def connect(address)
    @events << :connect
  end
  def setsockopt(*args)
    @events << args
  end
  def close
    @events << :closed
  end
  def accept_nonblock(exception:)
    [:sample, @local_address]
  end
  def recvmsg_nonblock(exception:)
    ["packet", @local_address, 0]
  end
end

def Socket.new(*)
  LocalEndpoint.new
end
def Socket.ip_address_list
  []
end
def IO.select(sockets)
  raise "unexpected transport" unless sockets.all? { |socket| LocalEndpoint === socket }
  [sockets, [], []]
end

host = "127.0.0.1"
local = Addrinfo.tcp(host, 7001)
peer = Addrinfo.tcp(host, 7002)
p [peer.connect(&:events), peer.connect_from(local, &:events), local.connect_to(peer, &:events)]
p [local.bind(&:events), local.listen(2, &:events), Socket.tcp(host, 7002, &:events)]
Socket.tcp_server_sockets(host, 7001) do |endpoints|
  Socket.accept_loop(endpoints) { |client, addr| p [client, addr.ip_port]; break }
end
Socket.udp_server_sockets(host, 7003) { |endpoints| p endpoints.first.local_address.ip_port }
Socket.tcp_server_loop(host, 7001) do |client, addr|
  p [client, addr.ip_port]
  break
end
Socket.udp_server_loop(host, 7003) do |message, sender|
  p [message, sender.local_address.ip_port]
  break
end
Dir.mktmpdir do |dir|
  Dir.chdir(dir) do
    path = "fixture"
    p Socket.unix(path, &:events)
    endpoint = Socket.unix_server_socket(path)
    endpoint.close
    p endpoint.events
    # The server helper expects its endpoint to leave a path for cleanup.
    File.write(path, "")
    Socket.unix_server_loop(path) do |client, addr|
      p [client, addr.unix_path == path]
      break
    end
    p File.exist?(path)
  end
end
