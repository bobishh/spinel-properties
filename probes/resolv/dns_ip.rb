# targets: Resolv::IPv4#== Resolv::IPv4#address Resolv::IPv4#eql? Resolv::IPv4#hash Resolv::IPv4#inspect Resolv::IPv4#to_name Resolv::IPv4#to_s Resolv::IPv4.create Resolv::IPv6#== Resolv::IPv6#address Resolv::IPv6#eql? Resolv::IPv6#hash Resolv::IPv6#inspect Resolv::IPv6#to_name Resolv::IPv6#to_s Resolv::IPv6.create
require "resolv"
[[Resolv::IPv4, "192.0.2.1"], [Resolv::IPv6, "2001:db8::1"]].each do |k, text|
  a = k.create(text)
  b = k.create(a.to_s)
  p [:address, a.address.bytes, a.to_s, a.inspect, a.to_name.to_s]
  p [:same, a == b, a.eql?(b), a.hash == b.hash]
  begin
    k.create("bad")
  rescue ArgumentError => e
    p [:invalid, e.class]
  end
end
