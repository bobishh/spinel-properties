# targets: Gem::Resolv::DNS::Name.create Gem::Resolv::LOC::Size.create Gem::Resolv::LOC::Coord.create Gem::Resolv::LOC::Alt.create Gem::Resolv::LOC::Size#to_s Gem::Resolv::LOC::Size#inspect Gem::Resolv::LOC::Size#== Gem::Resolv::LOC::Size#eql? Gem::Resolv::LOC::Size#hash Gem::Resolv::LOC::Coord#to_s Gem::Resolv::LOC::Coord#inspect Gem::Resolv::LOC::Coord#== Gem::Resolv::LOC::Coord#eql? Gem::Resolv::LOC::Coord#hash Gem::Resolv::LOC::Alt#to_s Gem::Resolv::LOC::Alt#inspect Gem::Resolv::LOC::Alt#== Gem::Resolv::LOC::Alt#eql? Gem::Resolv::LOC::Alt#hash Gem::Resolv::LOC::Size#scalar Gem::Resolv::LOC::Coord#coordinates Gem::Resolv::LOC::Coord#orientation Gem::Resolv::LOC::Alt#altitude Gem::Resolv::DNS::Resource::LOC#version Gem::Resolv::DNS::Resource::LOC#ssize Gem::Resolv::DNS::Resource::LOC#hprecision Gem::Resolv::DNS::Resource::LOC#vprecision Gem::Resolv::DNS::Resource::LOC#latitude Gem::Resolv::DNS::Resource::LOC#longitude Gem::Resolv::DNS::Resource::LOC#altitude Gem::Resolv::DNS::Resource::MX#preference Gem::Resolv::DNS::Resource::MX#exchange Gem::Resolv::DNS::Name#to_s Gem::Resolv::DNS::Resource::SOA#mname Gem::Resolv::DNS::Resource::SOA#rname Gem::Resolv::DNS::Resource::SOA#serial Gem::Resolv::DNS::Resource::SOA#refresh Gem::Resolv::DNS::Resource::SOA#retry Gem::Resolv::DNS::Resource::SOA#expire Gem::Resolv::DNS::Resource::SOA#minimum Gem::Resolv::DNS::Resource::TXT#data Gem::Resolv::DNS::Resource::TXT#strings Gem::Resolv::DNS::Resource::HINFO#cpu Gem::Resolv::DNS::Resource::HINFO#os Gem::Resolv::DNS::Resource::MINFO#rmailbx Gem::Resolv::DNS::Resource::MINFO#emailbx Gem::Resolv::DNS::Resource::IN::SRV#priority Gem::Resolv::DNS::Resource::IN::SRV#weight Gem::Resolv::DNS::Resource::IN::SRV#port Gem::Resolv::DNS::Resource::IN::SRV#target Gem::Resolv::DNS::Resource::CAA#critical? Gem::Resolv::DNS::Resource::CAA#flags Gem::Resolv::DNS::Resource::CAA#tag Gem::Resolv::DNS::Resource::CAA#value Gem::Resolv::DNS::Resource::IN::WKS#address Gem::Resolv::IPv4#to_s Gem::Resolv::DNS::Resource::IN::WKS#protocol Gem::Resolv::DNS::Resource::IN::WKS#bitmap Gem::Resolv::DNS::Resource::Generic.create Gem::Resolv::DNS::Resource.get_class Gem::Resolv::DNS::Resource::Generic#data Gem::Resolv::DNS::Resource::LOC#encode_rdata Gem::Resolv::DNS::Message::MessageEncoder#to_s Gem::Resolv::DNS::Resource::LOC.decode_rdata Gem::Resolv::DNS::Resource#== Gem::Resolv::DNS::Resource::MX#encode_rdata Gem::Resolv::DNS::Resource::MX.decode_rdata Gem::Resolv::DNS::Resource::SOA#encode_rdata Gem::Resolv::DNS::Resource::SOA.decode_rdata Gem::Resolv::DNS::Resource::TXT#encode_rdata Gem::Resolv::DNS::Resource::TXT.decode_rdata Gem::Resolv::DNS::Resource::HINFO#encode_rdata Gem::Resolv::DNS::Resource::HINFO.decode_rdata Gem::Resolv::DNS::Resource::MINFO#encode_rdata Gem::Resolv::DNS::Resource::MINFO.decode_rdata Gem::Resolv::DNS::Resource::IN::SRV#encode_rdata Gem::Resolv::DNS::Resource::IN::SRV.decode_rdata Gem::Resolv::DNS::Resource::CAA#encode_rdata Gem::Resolv::DNS::Resource::CAA.decode_rdata Gem::Resolv::DNS::Resource::IN::WKS#encode_rdata Gem::Resolv::DNS::Resource::IN::WKS.decode_rdata Gem::Resolv::DNS::Resource::Generic#encode_rdata Gem::Resolv::DNS::Resource::Generic.decode_rdata Gem::Resolv::DNS::Resource::IN::A#encode_rdata Gem::Resolv::DNS::Resource::IN::A.decode_rdata Gem::Resolv::DNS::Resource::IN::AAAA#encode_rdata Gem::Resolv::DNS::Resource::IN::AAAA.decode_rdata Gem::Resolv::DNS::Resource::DomainName#encode_rdata Gem::Resolv::DNS::Resource::DomainName.decode_rdata
require "rubygems"
require "rubygems/vendor/resolv/lib/resolv"
d = Gem::Resolv::DNS
r = d::Resource::IN
name = d::Name.create("node.example.invalid.")
size = Gem::Resolv::LOC::Size.create("1m")
lat = Gem::Resolv::LOC::Coord.create("20 30 1.0 N")
alt = Gem::Resolv::LOC::Alt.create("20m")
[size,lat,alt].each do |num|
  p num.to_s,num.inspect,num == num.dup,num.eql?(num.dup),num.hash == num.dup.hash
end
p size.scalar.bytes,lat.coordinates.bytes,lat.orientation,alt.altitude.bytes
loc = r::LOC.new("\0",size,"2m","3m",lat,"10 20 0.5 E",alt)
p loc.version,loc.ssize.to_s,loc.hprecision.to_s,loc.vprecision.to_s,loc.latitude.to_s,loc.longitude.to_s,loc.altitude.to_s
mx = r::MX.new(10,name)
p mx.preference,mx.exchange.to_s
soa = r::SOA.new(name,name,123,900,30,5000,60)
p soa.mname.to_s,soa.rname.to_s,soa.serial,soa.refresh,soa.retry,soa.expire,soa.minimum
txt = r::TXT.new("part", " two")
p txt.data,txt.strings
host = r::HINFO.new("arm","test")
p host.cpu,host.os
mail = r::MINFO.new(name,name)
p mail.rmailbx.to_s,mail.emailbx.to_s
service = r::SRV.new(1,2,443,name)
p service.priority,service.weight,service.port,service.target.to_s
caa = r::CAA.new(128,"issue","example.invalid")
p caa.critical?,caa.flags,caa.tag,caa.value
wks = r::WKS.new("192.0.2.3",6,1)
p wks.address.to_s,wks.protocol,wks.bitmap
generic = d::Resource::Generic.create(65280,1)
p d::Resource.get_class(65280,1) == generic
custom = generic.new("raw")
p custom.data
records = [loc,mx,soa,txt,host,mail,service,caa,wks,custom,r::A.new("192.0.2.1"),r::AAAA.new("2001:db8::1"),r::NS.new(name)]
records.each do |record|
  data = d::Message::MessageEncoder.new { |io| record.encode_rdata(io) }.to_s
  d::Message::MessageDecoder.new(data) do |io|
    copy = record.class.decode_rdata(io)
    p record.class::TypeValue, data.bytesize, copy == record
  end
end
