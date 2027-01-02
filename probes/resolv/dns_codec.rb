# targets: Resolv::DNS::Message::MessageDecoder#get_bytes Resolv::DNS::Message::MessageDecoder#get_label Resolv::DNS::Message::MessageDecoder#get_labels Resolv::DNS::Message::MessageDecoder#get_length16 Resolv::DNS::Message::MessageDecoder#get_list Resolv::DNS::Message::MessageDecoder#get_name Resolv::DNS::Message::MessageDecoder#get_question Resolv::DNS::Message::MessageDecoder#get_rr Resolv::DNS::Message::MessageDecoder#get_string Resolv::DNS::Message::MessageDecoder#get_string_list Resolv::DNS::Message::MessageDecoder#get_unpack Resolv::DNS::Message::MessageDecoder#inspect Resolv::DNS::Message::MessageEncoder#put_bytes Resolv::DNS::Message::MessageEncoder#put_label Resolv::DNS::Message::MessageEncoder#put_labels Resolv::DNS::Message::MessageEncoder#put_length16 Resolv::DNS::Message::MessageEncoder#put_name Resolv::DNS::Message::MessageEncoder#put_pack Resolv::DNS::Message::MessageEncoder#put_string Resolv::DNS::Message::MessageEncoder#put_string_list Resolv::DNS::Message::MessageEncoder#to_s
require "resolv"
k = Resolv::DNS::Message
name = Resolv::DNS::Name.create("x.invalid.")
data = k::MessageEncoder.new do |e|
  e.put_bytes("a")
  e.put_pack("n", 255)
  e.put_length16 { e.put_string("x") }
  e.put_label("text")
  e.put_name(name)
  e.put_labels(name.to_a)
  e.put_string_list(["", "tail"])
end.to_s
k::MessageDecoder.new(data) do |d|
  p [:head, d.inspect.include?("MessageDecoder"), d.get_bytes(1), d.get_unpack("n"), d.get_length16 { |n| [n,d.get_string] }]
  p [:label, d.get_label.to_s, d.get_name.to_s, d.get_labels.map(&:to_s), d.get_string_list]
end
k::MessageDecoder.new("xyz") { |d| p [:list, d.get_list { d.get_bytes(1) }] }
m = k.new(1)
a = Resolv::DNS::Resource::IN::A.new("192.0.2.1")
m.add_question(name, a.class)
m.add_answer(name, 1, a)
k::MessageDecoder.new(m.encode) do |d|
  d.get_bytes(12)
  p [:question, d.get_question.first.to_s, d.get_rr.last.address.to_s]
end
