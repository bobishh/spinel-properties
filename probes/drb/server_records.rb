# targets: DRb::DRbServer#alive? DRb::DRbServer#config DRb::DRbServer#front DRb::DRbServer#here? DRb::DRbServer#stop_service DRb::DRbServer#thread DRb::DRbServer#to_id DRb::DRbServer#to_obj DRb::DRbServer#uri DRb::DRbServer#verbose DRb::DRbServer#verbose= DRb::DRbServer.default_acl DRb::DRbServer.default_argc_limit DRb::DRbServer.default_id_conv DRb::DRbServer.default_load_limit DRb::DRbServer::InvokeMethod#perform
require "drb"

class LocalState
  def initialize
    @done = false
  end

  def alive?
    !@done
  end

  def shutdown
    @done = true
  end

  def join
    raise "shutdown missing" unless @done
  end
end

# Supply a local record in place of opening a listener and running its loop.
class LocalRecord < DRb::DRbServer
  def initialize(front, state)
    @config = self.class.make_config
    @idconv = @config[:idconv]
    @uri = "memory:items"
    @exported_uri = [@uri]
    @front = front
    @protocol = state
    @thread = state
  end
end

server = DRb::DRbServer
converter = DRb::DRbIdConv.new
server.default_acl(nil)
server.default_argc_limit(4)
server.default_id_conv(converter)
server.default_load_limit(1024)
state = LocalState.new
record = LocalRecord.new({"items" => ["a", "b"]}, state)
settings = record.config
p [:defaults, settings[:tcp_acl], settings[:argc_limit], settings[:load_limit], settings[:idconv].equal?(converter)]
p [:record, record.uri, record.here?(record.uri), record.here?("memory:other"), record.front]
p [:before, record.verbose, record.alive?, record.thread.equal?(state)]
record.verbose = true
p [:after, record.verbose, settings[:verbose], server.verbose]
items = record.to_obj(DRb::DRbURIOption.new("items"))
id = record.to_id(items)
p [:identity, record.to_id(record.front), record.to_obj(nil).equal?(record.front), record.to_obj(id).equal?(items)]

request = Struct.new(:recv_request)
client = request.new([items, "join", ["-"], nil])
p [:joined, server::InvokeMethod.new(record, client).perform]
client = request.new([items, "map", [], proc { |value| value.upcase }])
p [:mapped, server::InvokeMethod.new(record, client).perform]
record.stop_service
p [:stopped, record.alive?]
