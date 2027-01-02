# targets: Resolv::DNS::Resource::HINFO#cpu Resolv::DNS::Resource::HINFO#encode_rdata Resolv::DNS::Resource::HINFO#os Resolv::DNS::Resource::HINFO.decode_rdata Resolv::DNS::Resource::IN::A#address Resolv::DNS::Resource::IN::A#encode_rdata Resolv::DNS::Resource::IN::A.decode_rdata Resolv::DNS::Resource::IN::AAAA#address Resolv::DNS::Resource::IN::AAAA#encode_rdata Resolv::DNS::Resource::IN::AAAA.decode_rdata Resolv::DNS::Resource::IN::SRV#encode_rdata Resolv::DNS::Resource::IN::SRV#port Resolv::DNS::Resource::IN::SRV#priority Resolv::DNS::Resource::IN::SRV#target Resolv::DNS::Resource::IN::SRV#weight Resolv::DNS::Resource::IN::SRV.decode_rdata Resolv::DNS::Resource::IN::WKS#address Resolv::DNS::Resource::IN::WKS#bitmap Resolv::DNS::Resource::IN::WKS#encode_rdata Resolv::DNS::Resource::IN::WKS#protocol Resolv::DNS::Resource::IN::WKS.decode_rdata
require "resolv"
name = Resolv::DNS::Name.create("example.invalid.")
def round_trip(r)
  wire = Resolv::DNS::Message::MessageEncoder.new { |e| r.encode_rdata(e) }.to_s
  Resolv::DNS::Message::MessageDecoder.new(wire) { |d| p [:round, r.class, r.class.decode_rdata(d) == r] }
end
r = Resolv::DNS::Resource::IN::A.new("192.0.2.1")
p [:fields, r.address.to_s]
round_trip(r)
r = Resolv::DNS::Resource::IN::AAAA.new("2001:db8::1")
p [:fields, r.address.to_s]
round_trip(r)
r = Resolv::DNS::Resource::IN::SRV.new(1, 2, 80, name)
p [:fields, r.priority, r.weight, r.port, r.target.to_s]
round_trip(r)
r = Resolv::DNS::Resource::IN::WKS.new("192.0.2.2", 6, "\0")
p [:fields, r.address.to_s, r.protocol, r.bitmap.bytes]
round_trip(r)
r = Resolv::DNS::Resource::HINFO.new("cpu", "os")
p [:fields, r.cpu, r.os]
round_trip(r)
