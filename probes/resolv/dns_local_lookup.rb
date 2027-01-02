# targets: Resolv#each_address Resolv#each_name Resolv#getaddress Resolv#getaddresses Resolv#getname Resolv#getnames Resolv::Hosts#each_address Resolv::Hosts#each_name Resolv::Hosts#getaddress Resolv::Hosts#getaddresses Resolv::Hosts#getname Resolv::Hosts#getnames Resolv::Hosts#lazy_initialize
require "resolv"
File.write("local.hosts", "192.0.2.1 one.invalid alias.invalid\n192.0.2.2 one.invalid\n")
local = Resolv::Hosts.new("local.hosts")
local.lazy_initialize
[local, Resolv.new([local])].each do |h|
  p [:addresses, h.getaddress("one.invalid"), h.getaddresses("one.invalid"), h.getaddresses("absent.invalid")]
  p [:names, h.getname("192.0.2.1"), h.getnames("192.0.2.1")]
  seen = []
  h.each_address("one.invalid") { |a| seen << a }
  h.each_name("192.0.2.2") { |n| seen << n }
  p [:order, seen]
end
