# targets: Resolv::DNS::SvcParam.key_name Resolv::DNS::SvcParam.key_number Resolv::DNS::SvcParam::ALPN#encode Resolv::DNS::SvcParam::ALPN#protocol_ids Resolv::DNS::SvcParam::ALPN.decode Resolv::DNS::SvcParam::DoHPath#encode Resolv::DNS::SvcParam::DoHPath#template Resolv::DNS::SvcParam::DoHPath.decode Resolv::DNS::SvcParam::Generic#encode Resolv::DNS::SvcParam::Generic#value Resolv::DNS::SvcParam::Generic.create Resolv::DNS::SvcParam::Generic.decode Resolv::DNS::SvcParam::IPv4Hint#addresses Resolv::DNS::SvcParam::IPv4Hint#encode Resolv::DNS::SvcParam::IPv4Hint.decode Resolv::DNS::SvcParam::IPv6Hint#addresses Resolv::DNS::SvcParam::IPv6Hint#encode Resolv::DNS::SvcParam::IPv6Hint.decode Resolv::DNS::SvcParam::Mandatory#encode Resolv::DNS::SvcParam::Mandatory#keys Resolv::DNS::SvcParam::Mandatory.decode Resolv::DNS::SvcParam::NoDefaultALPN#encode Resolv::DNS::SvcParam::NoDefaultALPN.decode Resolv::DNS::SvcParam::Port#encode Resolv::DNS::SvcParam::Port#port Resolv::DNS::SvcParam::Port.decode Resolv::DNS::SvcParams#[] Resolv::DNS::SvcParams#add Resolv::DNS::SvcParams#count Resolv::DNS::SvcParams#delete Resolv::DNS::SvcParams#each Resolv::DNS::SvcParams#empty? Resolv::DNS::SvcParams#encode Resolv::DNS::SvcParams.decode
require "resolv"
k = Resolv::DNS::SvcParam
a = k::ALPN.new(["a","b"])
v4 = k::IPv4Hint.new(["192.0.2.2"])
v6 = k::IPv6Hint.new(["2001:db8::1"])
m = k::Mandatory.new([1,3])
port = k::Port.new(80)
g = k::Generic.create(64000).new("abc")
path = k::DoHPath.new("/local")
p [:values, a.protocol_ids, v4.addresses.map(&:to_s), v6.addresses.map(&:to_s), m.keys, port.port, g.value, path.template]
all = Resolv::DNS::SvcParams.new
p [:empty, all.empty?, all.count]
[a, v4, v6, m, port, g, path, k::NoDefaultALPN.new].each do |param|
  all.add(param)
  wire = Resolv::DNS::Message::MessageEncoder.new { |e| param.encode(e) }.to_s
  Resolv::DNS::Message::MessageDecoder.new(wire) do |d|
    copy = param.class.decode(d)
    p [:param, copy.class.key_name, copy.class.key_number]
  end
end
wire = Resolv::DNS::Message::MessageEncoder.new { |e| all.encode(e) }.to_s
Resolv::DNS::Message::MessageDecoder.new(wire) do |d|
  copy = Resolv::DNS::SvcParams.decode(d)
  p [:round, copy.each.map { |x| x.class.key_name }, copy[:port].port, copy.delete(:port).port, copy.count]
end
