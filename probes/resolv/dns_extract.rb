# targets: Resolv::DNS#close Resolv::DNS#extract_resources Resolv::DNS#lazy_initialize Resolv::DNS#timeouts= Resolv::DNS.open
require "resolv"
k = Resolv::DNS
opts = {nameserver: ["192.0.2.1"], search: [], use_ipv6: false}
k.open(opts) do |dns|
  dns.timeouts = [1]
  dns.lazy_initialize
  msg = k::Message.new(0)
  item = k::Resource::IN::A.new("192.0.2.2")
  msg.add_answer("one.invalid.", 1, item)
  ["one.invalid.", "two.invalid."].each do |name|
    found = []
    dns.extract_resources(msg, name, item.class) { |r| found << r.address.to_s }
    p [:match, name, found]
  end
  p [:close, dns.close.nil?]
end
