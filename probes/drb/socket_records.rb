# targets: DRb::DRbTCPSocket#accept DRb::DRbTCPSocket#alive? DRb::DRbTCPSocket#close DRb::DRbTCPSocket#peeraddr DRb::DRbTCPSocket#recv_reply DRb::DRbTCPSocket#recv_request DRb::DRbTCPSocket#send_reply DRb::DRbTCPSocket#send_request DRb::DRbTCPSocket#set_sockopt DRb::DRbTCPSocket#shutdown DRb::DRbTCPSocket#stream DRb::DRbTCPSocket#uri DRb::DRbTCPSocket.getservername DRb::DRbTCPSocket.open DRb::DRbTCPSocket.open_server DRb::DRbTCPSocket.open_server_inaddr_any
require "drb"
require "stringio"

class MemoryStream < StringIO
  attr_reader :options

  def self.open(host, port)
    new(host, port)
  end

  def initialize(host, port)
    super()
    binmode
    @host = host
    @port = port.zero? ? 4000 : port
    @options = []
  end

  def addr
    [@host.include?(":") ? "AF_INET6" : "AF_INET", @port, nil, @host]
  end

  def peeraddr
    ["AF_INET", 4001, nil, "192.0.2.2"]
  end

  def accept
    self.class.new("192.0.2.1", @port)
  end

  def setsockopt(*args)
    @options << args
    0
  end

  def to_io
    self
  end

  def wait_readable(timeout)
    !eof?
  end
end

# Scope the synthetic endpoint, address records and shutdown signal to DRb.
class DRb::DRbTCPSocket
  TCPSocket = MemoryStream
  TCPServer = MemoryStream
  module Socket
    IPPROTO_TCP = :tcp
    TCP_NODELAY = :no_delay
    AF_UNSPEC = :any
    SOCK_STREAM = :stream
    AI_PASSIVE = :passive

    def self.gethostname
      "local.invalid"
    end

    def self.getaddrinfo(host, *)
      return [["AF_INET6", 0, nil, "2001:db8::1"]] if host == "v6.invalid"
      [["AF_INET", 0, nil, "192.0.2.1"]]
    end
  end

  module IO
    def self.pipe
      signal = StringIO.new
      [signal, signal]
    end

    def self.select(readers)
      stream, signal = readers
      [[signal.closed? ? signal : stream], [], []]
    end
  end
end

transport = DRb::DRbTCPSocket
config = DRb::DRbServer.make_config
p [:host, transport.getservername]
v6 = transport.open_server_inaddr_any("v6.invalid", 4100)
p [:v6, v6.addr]
v6.close
listener = transport.open_server(nil, config)
connection = listener.accept
p [:accepted, listener.uri, connection.uri, connection.peeraddr, connection.alive?]
connection.close
listener.shutdown
p [:shutdown, listener.accept, connection.alive?]
listener.close

channel = transport.open("druby://192.0.2.1:4000", config)
stream = channel.stream
p [:options, channel.set_sockopt(stream), stream.options]
class LocalFront
  def to_obj(ref)
    ["item", ref]
  end
end
DRb.primary_server = LocalFront.new
proxy = DRb::DRbObject.new_with(channel.uri, 4)
channel.send_request(proxy, :join, ["-"], nil)
stream.rewind
p [:request, channel.recv_request]
stream.truncate(0)
stream.rewind
channel.send_reply(true, ["item", 4])
stream.rewind
p [:response, channel.recv_reply]
begin
  channel.recv_reply
rescue DRb::DRbConnError => e
  p [:eof, e.class]
end
channel.close
p [:closed, stream.closed?, channel.alive?]
