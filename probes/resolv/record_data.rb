# targets: Resolv::DNS::Resource::CAA#critical? Resolv::DNS::Resource::CAA#encode_rdata Resolv::DNS::Resource::CAA#flags Resolv::DNS::Resource::CAA#tag Resolv::DNS::Resource::CAA#value Resolv::DNS::Resource::CAA.decode_rdata Resolv::DNS::Resource::ClassHash.[]=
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
resource=Resolv::DNS::Resource
record=resource::CAA
msg=Resolv::DNS::Message
[0,128,255].each do |flags|
  entry=record.new(flags,"example","text")
  payload=msg::MessageEncoder.new { |out| entry.encode_rdata(out) }.to_s
  msg::MessageDecoder.new(payload) do |input|
    copy=record.decode_rdata(input)
    p [:fields,copy.flags,copy.critical?,copy.tag,copy.value]
  end
end
begin
  record.new(0,"","text")
rescue ArgumentError => error
  p [:empty,error.class]
end
resource::ClassHash[[65533,1]]=record
p [:registered,resource.get_class(65533,1)==record]
