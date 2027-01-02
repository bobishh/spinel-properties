# targets: DRb.start_service DRb::DRbConn.make_pool DRb::DRbServer#check_insecure_method DRb::ThreadObject#_execute DRb::ThreadObject#alive? DRb::ThreadObject#kill DRb::ThreadObject#method_missing Rinda::TupleSpaceProxy#take
require "drb/drb"
require "rinda/rinda"

# Local object registry with no socket, no requests and no peer.
class LocalProtocol
  def self.open_server(uri, config)
    raise DRb::DRbBadScheme unless uri == "fixture:local"
    new
  end
  def uri
    "fixture:local"
  end
  def accept
    nil
  end
  def close
  end
end

class LocalMove
  def move(port, template, timeout)
    DRb.to_obj(port.__drbref).push([template.first, timeout])
  end
end
DRb::DRbProtocol.add_protocol(LocalProtocol)
server = DRb.start_service("fixture:local", [], auto_load: false)
server.thread.join
begin
  p [server.uri, server.check_insecure_method("sample", :size)]
  p Rinda::TupleSpaceProxy.new(LocalMove.new).take([:key, nil], 0)
ensure
  server.stop_service
end
pool = DRb::DRbConn.make_pool
begin
  link = Struct.new(:uri, :alive?).new("fixture:local", true)
  p pool.method_missing(:take, link.uri)
  p [pool.alive?, pool.store(link) == link, pool.take(link.uri) == link, pool.take(link.uri)]
ensure
  pool.kill
end
p pool.alive?
queue = DRb::ThreadObject.new do |worker|
  worker._execute { |message| message.reverse }
end
p queue.example(7)
queue.kill
