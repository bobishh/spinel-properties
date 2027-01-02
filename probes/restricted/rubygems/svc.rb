# targets: Gem::Resolv::DNS::SvcParam::Generic.create Gem::Resolv::DNS::SvcParam::ALPN#protocol_ids Gem::Resolv::DNS::SvcParam::Mandatory#keys Gem::Resolv::DNS::SvcParam::IPv4Hint#addresses Gem::Resolv::DNS::SvcParam::IPv6Hint#addresses Gem::Resolv::DNS::SvcParam::Port#port Gem::Resolv::DNS::SvcParam::DoHPath#template Gem::Resolv::DNS::SvcParam::Generic#value Gem::Resolv::DNS::SvcParam::Generic#encode Gem::Resolv::DNS::SvcParam::Generic.decode Gem::Resolv::DNS::SvcParam.key_name Gem::Resolv::DNS::SvcParam.key_number Gem::Resolv::DNS::SvcParam::ALPN#encode Gem::Resolv::DNS::SvcParam::ALPN.decode Gem::Resolv::DNS::SvcParam::Mandatory#encode Gem::Resolv::DNS::SvcParam::Mandatory.decode Gem::Resolv::DNS::SvcParam::IPv4Hint#encode Gem::Resolv::DNS::SvcParam::IPv4Hint.decode Gem::Resolv::DNS::SvcParam::IPv6Hint#encode Gem::Resolv::DNS::SvcParam::IPv6Hint.decode Gem::Resolv::DNS::SvcParam::Port#encode Gem::Resolv::DNS::SvcParam::Port.decode Gem::Resolv::DNS::SvcParam::DoHPath#encode Gem::Resolv::DNS::SvcParam::DoHPath.decode Gem::Resolv::DNS::SvcParam::NoDefaultALPN#encode Gem::Resolv::DNS::SvcParam::NoDefaultALPN.decode Gem::Resolv::DNS::SvcParams#empty? Gem::Resolv::DNS::SvcParams#add Gem::Resolv::DNS::SvcParams#[] Gem::Resolv::DNS::SvcParams#delete Gem::Resolv::DNS::SvcParams#count Gem::Resolv::DNS::SvcParams#each Gem::Resolv::DNS::SvcParams#encode Gem::Resolv::DNS::SvcParams.decode Gem::Resolv::DNS::Resource::IN::ServiceBinding#alias_mode? Gem::Resolv::DNS::Resource::IN::ServiceBinding#service_mode? Gem::Resolv::DNS::Resource::IN::ServiceBinding#target Gem::Resolv::DNS::Resource::IN::ServiceBinding#priority Gem::Resolv::DNS::Resource::IN::ServiceBinding#params Gem::Resolv::DNS::Resource::IN::ServiceBinding#encode_rdata Gem::Resolv::DNS::Resource::IN::ServiceBinding.decode_rdata
require "rubygems"
require "rubygems/vendor/resolv/lib/resolv"
d = Gem::Resolv::DNS
s = d::SvcParam
alpn = s::ALPN.new(["h2","http/1.1"])
mand = s::Mandatory.new([1,3])
address = s::IPv4Hint.new(["192.0.2.1"])
address6 = s::IPv6Hint.new(["2001:db8::1"])
port = s::Port.new(8443)
doh = s::DoHPath.new("/dns-query{?dns}")
custom = s::Generic.create(65280).new("abc")
p alpn.protocol_ids,mand.keys,address.addresses.map(&:to_s),address6.addresses.map(&:to_s),port.port,doh.template,custom.value
items = [custom,alpn,mand,address,address6,port,doh,s::NoDefaultALPN.new]
items.each do |item|
  data = d::Message::MessageEncoder.new { |io| item.encode(io) }.to_s
  d::Message::MessageDecoder.new(data) do |io|
    decoded = item.class.decode(io)
    p decoded.class.key_name,decoded.class.key_number,data.bytes
  end
end
params = d::SvcParams.new
p params.empty?
items.each { |item| params.add(item) }
params.add(s::Port.new(443))
p params[3].port,params.delete(65280).value,params.count
params.each { |param| p param.class.key_number }
blob = d::Message::MessageEncoder.new { |io| params.encode(io) }.to_s
d::Message::MessageDecoder.new(blob) { |io| p d::SvcParams.decode(io).count }
srv = d::Resource::IN::HTTPS.new(1,"example.invalid.",params)
p srv.alias_mode?,srv.service_mode?,srv.target.to_s,srv.priority,srv.params.count
data = d::Message::MessageEncoder.new { |io| srv.encode_rdata(io) }.to_s
d::Message::MessageDecoder.new(data) { |io| p srv.class.decode_rdata(io).params[3].port }
