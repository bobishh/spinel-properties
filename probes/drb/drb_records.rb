# targets: DRb.front DRb.install_acl DRb.install_id_conv DRb.primary_server= DRb.regist_server DRb.remove_server DRb.stop_service DRb.to_id DRb.to_obj DRb.uri DRb::DRbMessage#recv_request DRb::DRbObject#method_missing DRb::DRbObject.with_friend
require "drb"
require "stringio"

# Keep the record and identity mapping local. Never start a service.
class LocalRecord < DRb::DRbServer
  def initialize(uri, front)
    @uri = uri
    @exported_uri = [uri]
    @front = front
    @idconv = DRb.config[:idconv]
  end
end

converter = DRb::DRbIdConv.new
DRb.install_id_conv(converter)
DRb.install_acl(nil)
p [:defaults, DRb.config[:idconv].equal?(converter), DRb.config[:tcp_acl]]
one = LocalRecord.new("memory:one", ["a", "b"])
two = LocalRecord.new("memory:two", ["c"])
DRb.primary_server = one
DRb.regist_server(two)
p [:current, DRb.uri, DRb.front, DRb.to_id(one.front), DRb.to_obj(nil)]
ref = DRb.to_id(two.front)
p [:identity, DRb.to_obj(ref).equal?(two.front)]
p [:friend, DRb::DRbObject.with_friend(two.uri) { [DRb.uri, DRb.front] }, DRb.uri]
DRb.remove_server(two)
p [:removed, DRb.fetch_server(two.uri), DRb.uri]

proxy = DRb::DRbObject.new_with(one.uri, nil)
raise "expected local target" unless DRb.here?(proxy.__drburi)
p [:result, proxy.method_missing(:join, "-")]
codec = DRb::DRbMessage.new(load_limit: 1024, argc_limit: 2)
buffer = StringIO.new
codec.send_request(buffer, proxy, :join, ["-"], nil)
buffer.rewind
p [:message, codec.recv_request(buffer)]
DRb.primary_server = nil
p [:inactive, DRb.stop_service, DRb.primary_server]
begin
  DRb.front
rescue DRb::DRbServerNotFound => e
  p [:missing, e.class]
end
