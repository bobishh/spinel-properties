# targets: IPAddr#ipv4_compat IPAddr#ipv4_compat? IPAddr#ipv4_mapped IPAddr#ipv4_mapped? IPAddr#ip6_arpa IPAddr#ip6_int IPAddr#zone_id IPAddr#zone_id= IPAddr#to_json IPAddr#as_json
require "ipaddr"
require "json"
v4=IPAddr.new("192.0.2.7")
p [:json,v4.as_json,v4.to_json]
[v4.ipv4_compat,v4.ipv4_mapped,IPAddr.new("2001:db8::1")].each do |a|
  p [a.to_s,a.ipv4_compat?,a.ipv4_mapped?,a.ip6_int,a.ip6_arpa]
end
a=IPAddr.new("fe80::1%test")
p a.zone_id
a.zone_id="%other"
p [a.zone_id,a.to_s]
