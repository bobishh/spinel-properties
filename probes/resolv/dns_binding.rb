# targets: Resolv::DNS::Resource::IN::ServiceBinding#alias_mode? Resolv::DNS::Resource::IN::ServiceBinding#encode_rdata Resolv::DNS::Resource::IN::ServiceBinding#params Resolv::DNS::Resource::IN::ServiceBinding#priority Resolv::DNS::Resource::IN::ServiceBinding#service_mode? Resolv::DNS::Resource::IN::ServiceBinding#target Resolv::DNS::Resource::IN::ServiceBinding.decode_rdata
require "resolv"
k = Resolv::DNS::Resource::IN::ServiceBinding
[0,1].each do |n|
  r = k.new(n, "example.invalid.")
  wire = Resolv::DNS::Message::MessageEncoder.new { |e| r.encode_rdata(e) }.to_s
  Resolv::DNS::Message::MessageDecoder.new(wire) do |d|
    b = k.decode_rdata(d)
    p [:mode, b.priority, b.target.to_s, b.alias_mode?, b.service_mode?, b.params.empty?]
  end
end
