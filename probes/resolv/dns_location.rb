# targets: Resolv::DNS::Resource::LOC#altitude Resolv::DNS::Resource::LOC#encode_rdata Resolv::DNS::Resource::LOC#hprecision Resolv::DNS::Resource::LOC#latitude Resolv::DNS::Resource::LOC#longitude Resolv::DNS::Resource::LOC#ssize Resolv::DNS::Resource::LOC#version Resolv::DNS::Resource::LOC#vprecision Resolv::DNS::Resource::LOC.decode_rdata Resolv::LOC::Alt#== Resolv::LOC::Alt#altitude Resolv::LOC::Alt#eql? Resolv::LOC::Alt#hash Resolv::LOC::Alt#inspect Resolv::LOC::Alt#to_s Resolv::LOC::Alt.create Resolv::LOC::Coord#== Resolv::LOC::Coord#coordinates Resolv::LOC::Coord#eql? Resolv::LOC::Coord#hash Resolv::LOC::Coord#inspect Resolv::LOC::Coord#orientation Resolv::LOC::Coord#to_s Resolv::LOC::Coord.create Resolv::LOC::Size#== Resolv::LOC::Size#eql? Resolv::LOC::Size#hash Resolv::LOC::Size#inspect Resolv::LOC::Size#scalar Resolv::LOC::Size#to_s Resolv::LOC::Size.create
require "resolv"
c = Resolv::LOC::Coord.create("12 34 56.000 N")
a = Resolv::LOC::Alt.create("1m")
s = Resolv::LOC::Size.create("10m")
[c, a, s].each do |v|
  copy = v.dup
  p [:copy, v.to_s, v.inspect, v == copy, v.eql?(copy), v.hash == copy.hash]
end
p [:data, c.coordinates.bytes, c.orientation, a.altitude.bytes, s.scalar.bytes]
r = Resolv::DNS::Resource::LOC.new("\0", s, s, s, c, "1 2 3.000 E", a)
p [:record, r.version, r.ssize.to_s, r.hprecision.to_s, r.vprecision.to_s, r.latitude.to_s, r.longitude.to_s, r.altitude.to_s]
wire = Resolv::DNS::Message::MessageEncoder.new { |e| r.encode_rdata(e) }.to_s
Resolv::DNS::Message::MessageDecoder.new(wire) { |d| p [:decoded, Resolv::DNS::Resource::LOC.decode_rdata(d) == r] }
