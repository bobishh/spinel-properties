# targets: DRb::DRbConn#alive? DRb::DRbConn#close DRb::DRbConn#send_message DRb::DRbConn#uri DRb::DRbConn.stop_pool DRb::DRbProtocol.add_protocol DRb::DRbProtocol.auto_load DRb::DRbProtocol.open DRb::DRbProtocol.open_server DRb::DRbConn.open
require "drb"

class MemoryProtocol
  def self.open(uri, config)
    raise DRb::DRbBadScheme unless uri == "memory:demo"
    new
  end

  def self.open_server(uri, config)
    [:local, uri, config[:label]]
  end

  def send_request(ref, name, args, block)
    @request = [ref.__drbref, name, args, block]
  end

  def recv_reply
    [true, @request]
  end

  def alive?
    true
  end

  def close
    @request = nil
  end
end

uri = "memory:demo"
protocol = DRb::DRbProtocol
protocol.add_protocol(MemoryProtocol)
p [:load, protocol.auto_load(uri), protocol.open(uri, {}).class]
p [:server, protocol.open_server(uri, label: "test")]
begin
  protocol.open("other:demo", auto_load: false)
rescue DRb::DRbBadURI => e
  p [:unknown, e.class]
end
connection = DRb::DRbConn.new(uri)
p [:active, connection.uri, connection.alive?]
ref = DRb::DRbObject.new_with(uri, 7)
p [:reply, connection.send_message(ref, :take, [3], nil)]
connection.close
p [:closed, connection.alive?, DRb::DRbConn.stop_pool]

# Exercise the inherited connection lifecycle with a synchronous pool.
class LocalConnections < DRb::DRbConn
  class Pool
    def alive?
      true
    end

    def take(uri)
      connection = @saved
      @saved = nil
      connection if connection && connection.uri == uri
    end

    def store(connection)
      @saved = connection
    end
  end

  def self.make_pool
    Pool.new
  end
end

first = nil
p LocalConnections.open(uri) { |conn| first = conn; [true, conn.uri] }
p LocalConnections.open(uri) { |conn| [false, conn.equal?(first)] }
p [:discarded, first.alive?]
