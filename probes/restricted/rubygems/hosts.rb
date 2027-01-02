# targets: Gem::Resolv::Hosts#lazy_initialize Gem::Resolv::Hosts#getaddress Gem::Resolv::Hosts#getaddresses Gem::Resolv::Hosts#each_address Gem::Resolv::Hosts#getname Gem::Resolv::Hosts#getnames Gem::Resolv::Hosts#each_name Gem::Resolv#getaddress Gem::Resolv#getaddresses Gem::Resolv#each_address Gem::Resolv#getname Gem::Resolv#getnames Gem::Resolv#each_name Gem::Resolv.getaddress Gem::Resolv.getaddresses Gem::Resolv.each_address Gem::Resolv.getname Gem::Resolv.getnames Gem::Resolv.each_name Gem::Resolv::DNS::Config.parse_resolv_conf Gem::Resolv::DNS::Config.default_config_hash Gem::Resolv::DNS::Config#lazy_initialize Gem::Resolv::DNS::Config#single? Gem::Resolv::DNS::Config#nameserver_port Gem::Resolv::DNS::Config#use_ipv6? Gem::Resolv::DNS::Config#generate_candidates Gem::Resolv::DNS::Config#generate_timeouts Gem::Resolv::DNS::Config#timeouts= Gem::Resolv::DNS::Config#resolv Gem::Resolv::DNS.open Gem::Resolv::DNS#lazy_initialize Gem::Resolv::DNS#timeouts= Gem::Resolv::DNS#extract_resources Gem::Resolv::DNS#close
require "rubygems"
require "rubygems/vendor/resolv/lib/resolv"
File.write("hosts","192.0.2.2 example.invalid alias.invalid\n192.0.2.3 example.invalid\n")
hosts = Gem::Resolv::Hosts.new("hosts")
hosts.lazy_initialize
Gem::Resolv::DefaultResolver.replace_resolvers([hosts])
[hosts,Gem::Resolv.new([hosts]),Gem::Resolv].each do |resolver|
  p resolver.getaddress("example.invalid"),resolver.getaddresses("example.invalid")
  resolver.each_address("alias.invalid") { |address| p address }
  p resolver.getname("192.0.2.2"),resolver.getnames("192.0.2.2")
  resolver.each_name("192.0.2.3") { |name| p name }
  p resolver.getaddresses("absent.invalid")
end
d = Gem::Resolv::DNS
File.write("config","nameserver 192.0.2.1\nsearch example.invalid\noptions ndots:2\n")
p d::Config.parse_resolv_conf("config"),d::Config.default_config_hash("config")
settings = {nameserver:["192.0.2.1"],search:["example.invalid"],use_ipv6:false}
config = d::Config.new(settings)
config.lazy_initialize
p config.single?,config.nameserver_port,config.use_ipv6?,config.generate_candidates("node").map(&:to_s),config.generate_timeouts
config.timeouts = [1,2]
config.resolv("test.invalid.") { |candidate,timeout,server,port| p candidate.to_s,timeout,server,port }
d.open(settings) do |dns|
  dns.lazy_initialize
  dns.timeouts = 1
  msg = d::Message.new(1)
  msg.add_answer("test.invalid.",5,d::Resource::IN::A.new("192.0.2.8"))
  dns.extract_resources(msg,d::Name.create("test.invalid."),d::Resource::IN::A) { |rec| p rec.address.to_s }
  dns.close
end
