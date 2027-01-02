# targets: Gem::Resolv::IPv4.create Gem::Resolv::IPv6.create Gem::Resolv::IPv4#address Gem::Resolv::IPv4#to_name Gem::Resolv::IPv4#inspect Gem::Resolv::IPv4#== Gem::Resolv::IPv4#eql? Gem::Resolv::IPv4#hash Gem::Resolv::IPv6#address Gem::Resolv::IPv6#to_name Gem::Resolv::IPv6#to_s Gem::Resolv::IPv6#inspect Gem::Resolv::IPv6#== Gem::Resolv::IPv6#eql? Gem::Resolv::IPv6#hash Gem::Resolv::DNS::Label.split Gem::Resolv::DNS::Label::Str#downcase Gem::Resolv::DNS::Label::Str#string Gem::Resolv::DNS::Label::Str#to_s Gem::Resolv::DNS::Label::Str#inspect Gem::Resolv::DNS::Label::Str#== Gem::Resolv::DNS::Label::Str#eql? Gem::Resolv::DNS::Label::Str#hash Gem::Resolv::DNS::Name#[] Gem::Resolv::DNS::Name#length Gem::Resolv::DNS::Name#absolute? Gem::Resolv::DNS::Name#inspect Gem::Resolv::DNS::Name#to_a Gem::Resolv::DNS::Name#subdomain_of? Gem::Resolv::DNS::Name#== Gem::Resolv::DNS::Name#eql? Gem::Resolv::DNS::Name#hash Gem::Resolv::DNS::Message#id= Gem::Resolv::DNS::Message#qr= Gem::Resolv::DNS::Message#opcode= Gem::Resolv::DNS::Message#aa= Gem::Resolv::DNS::Message#tc= Gem::Resolv::DNS::Message#rd= Gem::Resolv::DNS::Message#ra= Gem::Resolv::DNS::Message#rcode= Gem::Resolv::DNS::Message#add_question Gem::Resolv::DNS::Message#add_answer Gem::Resolv::DNS::Message#add_authority Gem::Resolv::DNS::Message#add_additional Gem::Resolv::DNS::Message#encode Gem::Resolv::DNS::Message.decode Gem::Resolv::DNS::Message#== Gem::Resolv::DNS::Message#id Gem::Resolv::DNS::Message#qr Gem::Resolv::DNS::Message#opcode Gem::Resolv::DNS::Message#aa Gem::Resolv::DNS::Message#tc Gem::Resolv::DNS::Message#rd Gem::Resolv::DNS::Message#ra Gem::Resolv::DNS::Message#rcode Gem::Resolv::DNS::Message#question Gem::Resolv::DNS::Message#answer Gem::Resolv::DNS::Message#authority Gem::Resolv::DNS::Message#additional Gem::Resolv::DNS::Message#each_question Gem::Resolv::DNS::Message#each_answer Gem::Resolv::DNS::Resource::IN::A#address Gem::Resolv::DNS::Message#each_authority Gem::Resolv::DNS::Resource::DomainName#name Gem::Resolv::DNS::Message#each_additional Gem::Resolv::DNS::Resource::IN::AAAA#address Gem::Resolv::DNS::Message#each_resource Gem::Resolv::DNS::Resource#ttl Gem::Resolv::DNS::Resource#eql? Gem::Resolv::DNS::Resource#hash Gem::Resolv::DNS::Message::MessageDecoder#inspect Gem::Resolv::DNS::Message::MessageDecoder#get_unpack Gem::Resolv::DNS::Message::MessageDecoder#get_question Gem::Resolv::DNS::Message::MessageDecoder#get_rr Gem::Resolv::DNS::Message::MessageEncoder#put_bytes Gem::Resolv::DNS::Message::MessageEncoder#put_pack Gem::Resolv::DNS::Message::MessageEncoder#put_label Gem::Resolv::DNS::Message::MessageEncoder#put_labels Gem::Resolv::DNS::Message::MessageEncoder#put_name Gem::Resolv::DNS::Message::MessageEncoder#put_string Gem::Resolv::DNS::Message::MessageEncoder#put_length16 Gem::Resolv::DNS::Message::MessageEncoder#put_string_list Gem::Resolv::DNS::Message::MessageDecoder#get_bytes Gem::Resolv::DNS::Message::MessageDecoder#get_label Gem::Resolv::DNS::Message::MessageDecoder#get_labels Gem::Resolv::DNS::Message::MessageDecoder#get_name Gem::Resolv::DNS::Message::MessageDecoder#get_string Gem::Resolv::DNS::Message::MessageDecoder#get_length16 Gem::Resolv::DNS::Message::MessageDecoder#get_string_list Gem::Resolv::DNS::Message::MessageDecoder#get_list
require "rubygems"
require "rubygems/vendor/resolv/lib/resolv"
d = Gem::Resolv::DNS
r = d::Resource::IN
v4 = Gem::Resolv::IPv4.create("192.0.2.5")
v6 = Gem::Resolv::IPv6.create("2001:db8::1")
[v4,v6].each do |ip|
  p ip.address.bytes,ip.to_name.to_s,ip.to_s,ip.inspect,ip == ip.dup,ip.eql?(ip.dup),ip.hash == ip.dup.hash
end
labels = d::Label.split("WWW.Example.invalid.")
label = d::Label::Str.new("WWW")
p label.downcase,label.string,label.to_s,label.inspect,label == labels.first,label.eql?(labels.first),label.hash == labels.first.hash
name = d::Name.create("www.example.invalid.")
zone = d::Name.create("example.invalid.")
p name[0].to_s,name.length,name.absolute?,name.inspect,name.to_a.map(&:to_s),name.to_s,name.subdomain_of?(zone)
p name == zone,name.eql?(name.dup),name.hash == name.dup.hash
m = d::Message.new(77)
m.id = 81
m.qr = 1
m.opcode = 0
m.aa = 1
m.tc = 0
m.rd = 1
m.ra = 1
m.rcode = 0
m.add_question(name,r::A)
m.add_answer(name,60,r::A.new(v4))
m.add_authority(zone,30,r::NS.new(name))
m.add_additional(name,10,r::AAAA.new(v6))
wire = m.encode
copy = d::Message.decode(wire)
p m == copy,copy.id,copy.qr,copy.opcode,copy.aa,copy.tc,copy.rd,copy.ra,copy.rcode
p copy.question.size,copy.answer.size,copy.authority.size,copy.additional.size
copy.each_question { |n,k| p n.to_s,k.name }
copy.each_answer { |n,t,a| p n.to_s,t,a.address.to_s }
copy.each_authority { |n,t,a| p n.to_s,t,a.name.to_s }
copy.each_additional { |n,t,a| p n.to_s,t,a.address.to_s }
copy.each_resource { |n,t,a| p a.class.name,a.ttl,a == a.dup,a.eql?(a.dup),a.hash == a.dup.hash }
d::Message::MessageDecoder.new(wire) do |io|
  p io.inspect.include?("Decoder"), io.get_unpack("nnnnnn")
  p io.get_question.first.to_s,io.get_rr[1]
end
blob = d::Message::MessageEncoder.new do |io|
  io.put_bytes("abc")
  io.put_pack("n",500)
  io.put_label(label)
  io.put_labels(name.to_a)
  io.put_name(name)
  io.put_string("first")
  io.put_length16 { io.put_string_list(["a","b"]) }
  io.put_string_list(["last"])
end
d::Message::MessageDecoder.new(blob.to_s) do |io|
  p io.get_bytes(3),io.get_unpack("n"),io.get_label.to_s,io.get_labels.map(&:to_s),io.get_name.to_s,io.get_string
  io.get_length16 { |len| p len,io.get_string_list }
  p io.get_list { io.get_string }
end
begin
  d::Message.decode(wire.byteslice(0,8))
rescue d::DecodeError => ex
  p ex.class.name
end
