# targets: Resolv::DNS::Resource::DomainName#encode_rdata Resolv::DNS::Resource::DomainName#name Resolv::DNS::Resource::DomainName.decode_rdata Resolv::DNS::Resource::MINFO#emailbx Resolv::DNS::Resource::MINFO#encode_rdata Resolv::DNS::Resource::MINFO#rmailbx Resolv::DNS::Resource::MINFO.decode_rdata Resolv::DNS::Resource::MX#encode_rdata Resolv::DNS::Resource::MX#exchange Resolv::DNS::Resource::MX#preference Resolv::DNS::Resource::MX.decode_rdata Resolv::DNS::Resource::SOA#encode_rdata Resolv::DNS::Resource::SOA#expire Resolv::DNS::Resource::SOA#minimum Resolv::DNS::Resource::SOA#mname Resolv::DNS::Resource::SOA#refresh Resolv::DNS::Resource::SOA#retry Resolv::DNS::Resource::SOA#rname Resolv::DNS::Resource::SOA#serial Resolv::DNS::Resource::SOA.decode_rdata Resolv::DNS::Resource::TXT#data Resolv::DNS::Resource::TXT#encode_rdata Resolv::DNS::Resource::TXT#strings Resolv::DNS::Resource::TXT.decode_rdata
require "resolv"
name = Resolv::DNS::Name.create("example.invalid.")
def round_trip(r)
  wire = Resolv::DNS::Message::MessageEncoder.new { |e| r.encode_rdata(e) }.to_s
  Resolv::DNS::Message::MessageDecoder.new(wire) { |d| p [:round, r.class, r.class.decode_rdata(d) == r] }
end
r = Resolv::DNS::Resource::MX.new(10, name)
p [:fields, r.preference, r.exchange.to_s]
round_trip(r)
r = Resolv::DNS::Resource::MINFO.new(name, name)
p [:fields, r.rmailbx.to_s, r.emailbx.to_s]
round_trip(r)
r = Resolv::DNS::Resource::TXT.new("a", "", "b")
p [:fields, r.strings, r.data]
round_trip(r)
r = Resolv::DNS::Resource::SOA.new(name, name, 1, 2, 3, 4, 5)
p [:fields, r.mname.to_s, r.rname.to_s, r.serial, r.refresh, r.retry, r.expire, r.minimum]
round_trip(r)
r = Resolv::DNS::Resource::DomainName.new(name)
p [:fields, r.name.to_s]
round_trip(r)
