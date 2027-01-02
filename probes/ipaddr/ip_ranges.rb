# targets: IPAddr#include? IPAddr#<=> IPAddr#== IPAddr#=== IPAddr#eql? IPAddr#hash IPAddr#ipv4? IPAddr#ipv6? IPAddr#mask IPAddr#native IPAddr#netmask IPAddr#prefix IPAddr#prefix= IPAddr#cidr IPAddr#private? IPAddr#link_local? IPAddr#loopback? IPAddr#to_range IPAddr#succ IPAddr#wildcard_mask
require "ipaddr"
["192.0.2.0/31", "2001:db8::/127", "127.0.0.1", "::1", "fe80::1", "10.0.0.1"].each do |s|
  a=IPAddr.new(s)
  b=a.dup
  p [:family,a.ipv4?,a.ipv6?,a.private?,a.link_local?,a.loopback?]
  p [:value,a == b,a.eql?(b),a.hash == b.hash,a <=> b,a.native.to_s]
  p [:range,a.to_range.first.to_s,a.to_range.last.to_s,a.include?(a.succ),a === a.succ.succ]
  p [:mask,a.cidr,a.netmask,a.wildcard_mask,a.mask(a.prefix).to_s]
  b.prefix=0
  p [:zero,b.prefix,b.include?(a)]
  begin
    b.prefix=129
  rescue ArgumentError => e
    p [:invalid,e.class]
  end
end
