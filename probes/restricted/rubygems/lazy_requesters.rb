# targets: Gem::Resolv::DNS#make_udp_requester Gem::Resolv::DNS::Requester#sender_for Gem::Resolv::DNS::Requester::ConnectedUDP#close Gem::Resolv::DNS::Requester::UnconnectedUDP#close Gem::Resolv::MDNS#make_udp_requester Gem::Resolv::MDNS#each_address Gem::Resolv::DNS::Requester#close
require "rubygems"
require "rubygems/vendor/resolv/lib/resolv"
d = Gem::Resolv::DNS
[["192.0.2.1"],["192.0.2.1","192.0.2.2"]].each do |servers|
  dns = d.new({nameserver:servers,search:[],use_ipv6:false})
  dns.lazy_initialize
  requester = dns.make_udp_requester
  p requester.class.name,requester.sender_for(nil,d::Message.new(1))
  requester.close
  dns.close
end
mdns = Gem::Resolv::MDNS.new({search:[],use_ipv6:false})
mdns.lazy_initialize
p mdns.make_udp_requester.class.name
items = []
mdns.each_address("example.invalid.") { |addr| items << addr.to_s }
p items
mdns.close
d::Requester.new.close
