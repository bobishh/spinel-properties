# targets: Resolv::DNS::Query#encode_rdata Resolv::DNS::Query.decode_rdata Resolv::DNS::Resource#== Resolv::DNS::Resource#encode_rdata Resolv::DNS::Resource#eql? Resolv::DNS::Resource#hash Resolv::DNS::Resource#ttl Resolv::DNS::Resource.decode_rdata Resolv::DNS::Resource.get_class Resolv::DNS::Resource::Generic#== Resolv::DNS::Resource::Generic#data Resolv::DNS::Resource::Generic#encode_rdata Resolv::DNS::Resource::Generic.create Resolv::DNS::Resource::Generic.decode_rdata Resolv::DNS::Resource::Generic.type_class_equal?
require "resolv"
k = Resolv::DNS::Resource
a = k::IN::A.new("192.0.2.1")
b = a.dup
p [:same, a == b, a.eql?(b), a.hash == b.hash, a.ttl, k.get_class(1,1) == a.class]
g = k::Generic.create(65000, 1)
r = g.new("abc")
wire = Resolv::DNS::Message::MessageEncoder.new { |e| r.encode_rdata(e) }.to_s
Resolv::DNS::Message::MessageDecoder.new(wire) do |d|
  copy = g.decode_rdata(d)
  p [:generic, copy.data, copy == r, k::Generic.type_class_equal?(g, copy.class)]
end
[k, Resolv::DNS::Query].each do |klass|
  begin
    klass.new.encode_rdata(nil)
  rescue NotImplementedError, StandardError => e
    p [:abstract_encode, e.class]
  end
  begin
    klass.decode_rdata(nil)
  rescue NotImplementedError, StandardError => e
    p [:abstract_decode, e.class]
  end
end
