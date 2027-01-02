# targets: Resolv::DNS.allocate_request_id Resolv::DNS.bind_random_port Resolv::DNS.free_request_id Resolv::DNS.random
require "stringio"

# The library initializes its default resolver at load time.
module FixedConfig
  def default_config_hash(*)
    { nameserver: ["192.0.2.1"], search: [], use_ipv6: false }
  end
end
class Resolv
  class DNS
    class Config
      singleton_class.prepend(FixedConfig)
    end
  end
end
require "resolv"
class LocalRecorder
  def bind(address,port)
    p [:local,address,port==0 || (1024..65535).cover?(port)]
    0
  end
end
dns=Resolv::DNS
p [:bound,dns.bind_random_port(LocalRecorder.new,"192.0.2.4")]
p [:range,dns.random(2..2)]
a=dns.allocate_request_id("local",123)
b=dns.allocate_request_id("local",123)
p [:different,a!=b]
dns.free_request_id("local",123,a)
dns.free_request_id("local",123,b)
p [:released,dns::RequestID.empty?]
