# targets: IPAddr#& IPAddr#| IPAddr#~ IPAddr#+ IPAddr#- IPAddr#<< IPAddr#>> IPAddr#to_i IPAddr#to_s IPAddr#to_string IPAddr#reverse IPAddr#hton IPAddr#inspect IPAddr#family IPAddr.new_ntoh IPAddr.ntop
require "ipaddr"
["192.0.2.1","2001:db8::1"].each do |text|
  a=IPAddr.new(text)
  p [a.family,a.inspect,a.to_i,a.to_s,a.to_string,a.reverse]
  p [(a & 255).to_s,(a | 15).to_s,(~a).to_s,(a << 1).to_s,(a >> 1).to_s,(a+1).to_s,(a-1).to_s]
  bytes=a.hton
  p [bytes.bytesize,IPAddr.new_ntoh(bytes)==a,IPAddr.ntop(bytes)]
end
begin
  IPAddr.ntop("bad")
rescue ArgumentError => e
  p [:length,e.class]
end
