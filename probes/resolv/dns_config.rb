# targets: Resolv::DNS::Config#generate_candidates Resolv::DNS::Config#generate_timeouts Resolv::DNS::Config#lazy_initialize Resolv::DNS::Config#nameserver_port Resolv::DNS::Config#resolv Resolv::DNS::Config#single? Resolv::DNS::Config#timeouts= Resolv::DNS::Config#use_ipv6? Resolv::DNS::Config.default_config_hash Resolv::DNS::Config.parse_resolv_conf
require "resolv"
File.write("local.conf", "nameserver 192.0.2.1\nsearch example.invalid\n")
k = Resolv::DNS::Config
opts = k.parse_resolv_conf("local.conf")
p [:read, opts, opts == k.default_config_hash("local.conf")]
c = k.new(opts.merge(use_ipv6: false))
c.lazy_initialize
p [:info, c.nameserver_port, c.single?, c.use_ipv6?, c.generate_timeouts]
p [:candidates, c.generate_candidates("local").map(&:to_s), c.generate_candidates("x.").map(&:to_s)]
c.timeouts = [1, 2]
attempts = []
c.resolv("x.") { |candidate, seconds, name, port| attempts << [candidate.to_s, seconds, name, port] }
p [:sequence, attempts]
