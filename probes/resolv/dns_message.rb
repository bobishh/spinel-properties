# targets: Resolv::DNS::Message#== Resolv::DNS::Message#aa Resolv::DNS::Message#aa= Resolv::DNS::Message#add_additional Resolv::DNS::Message#add_answer Resolv::DNS::Message#add_authority Resolv::DNS::Message#add_question Resolv::DNS::Message#additional Resolv::DNS::Message#answer Resolv::DNS::Message#authority Resolv::DNS::Message#each_additional Resolv::DNS::Message#each_answer Resolv::DNS::Message#each_authority Resolv::DNS::Message#each_question Resolv::DNS::Message#each_resource Resolv::DNS::Message#encode Resolv::DNS::Message#id Resolv::DNS::Message#id= Resolv::DNS::Message#opcode Resolv::DNS::Message#opcode= Resolv::DNS::Message#qr Resolv::DNS::Message#qr= Resolv::DNS::Message#question Resolv::DNS::Message#ra Resolv::DNS::Message#ra= Resolv::DNS::Message#rcode Resolv::DNS::Message#rcode= Resolv::DNS::Message#rd Resolv::DNS::Message#rd= Resolv::DNS::Message#tc Resolv::DNS::Message#tc= Resolv::DNS::Message.decode
require "resolv"
k = Resolv::DNS::Message
m = k.new(0)
m.id = 42
m.qr = 1
m.opcode = 0
m.aa = 1
m.tc = 0
m.rd = 1
m.ra = 0
m.rcode = 0
name = "example.invalid."
a = Resolv::DNS::Resource::IN::A.new("192.0.2.1")
m.add_question(name, a.class)
m.add_answer(name, 0, a)
m.add_authority(name, 2, a)
m.add_additional(name, 3, a)
copy = k.decode(m.encode)
p [:flags, m == copy, copy.id, copy.qr, copy.opcode, copy.aa, copy.tc, copy.rd, copy.ra, copy.rcode]
p [:counts, copy.question.length, copy.answer.length, copy.authority.length, copy.additional.length]
seen = []
copy.each_question { |n, type| seen << [n.to_s, type] }
copy.each_answer { |n, ttl, r| seen << ttl }
copy.each_authority { |n, ttl, r| seen << ttl }
copy.each_additional { |n, ttl, r| seen << ttl }
copy.each_resource { |n, ttl, r| seen << r.address.to_s }
p [:order, seen]
m.tc = 1
p [:truncated, k.decode(m.encode).answer]
