# targets: Bundler::SocketAddress#host Bundler::SocketAddress#port Bundler::SocketAddress#type Bundler::SocketAddress#to_socket_address Bundler::Settings::Mirror#uri= Bundler::Settings::TCPSocketProbe#replies? Bundler::MirrorSockets#any?
require "rubygems"
require "bundler"
require "bundler/vendored_uri"
require "bundler/mirror"
# Simulate address discovery and TCP transport entirely in memory.
class LocalSocket
  def setsockopt(level, option, enabled)
    raise unless enabled == 1
  end
  def connect_nonblock(address)
    address.bytesize > 0
  end
  def closed?
    false
  end
  def close
    @closed = true
  end
end
def Socket.getaddrinfo(host,port)
  [["AF_INET",port,host,"192.0.2.1"]]
end
def Socket.new(family,type,protocol)
  LocalSocket.new
end
addr = Bundler::SocketAddress.new("AF_INET","192.0.2.1",443)
p [addr.host,addr.port,addr.type,addr.to_socket_address.bytesize > 0]
mirror = Bundler::Settings::Mirror.new("https://fixture.invalid",1)
p Bundler::Settings::TCPSocketProbe.new.replies?(mirror) # outcome=test_double
p Bundler::MirrorSockets.new(mirror).any? { |socket,address,timeout| socket.class == LocalSocket && timeout == 1 } # outcome=test_double
