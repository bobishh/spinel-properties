# targets: Addrinfo.ip Addrinfo.tcp Addrinfo.udp Addrinfo.unix Addrinfo#afamily Addrinfo#canonname Addrinfo#family_addrinfo Addrinfo#inspect Addrinfo#inspect_sockaddr Addrinfo#ip? Addrinfo#ip_address Addrinfo#ip_port Addrinfo#ip_unpack Addrinfo#ipv4? Addrinfo#ipv4_loopback? Addrinfo#ipv4_multicast? Addrinfo#ipv4_private? Addrinfo#ipv6? Addrinfo#ipv6_linklocal? Addrinfo#ipv6_loopback? Addrinfo#ipv6_mc_global? Addrinfo#ipv6_mc_linklocal? Addrinfo#ipv6_mc_nodelocal? Addrinfo#ipv6_mc_orglocal? Addrinfo#ipv6_mc_sitelocal? Addrinfo#ipv6_multicast? Addrinfo#ipv6_sitelocal? Addrinfo#ipv6_to_ipv4 Addrinfo#ipv6_unique_local? Addrinfo#ipv6_unspecified? Addrinfo#ipv6_v4compat? Addrinfo#ipv6_v4mapped? Addrinfo#pfamily Addrinfo#protocol Addrinfo#socktype Addrinfo#to_s Addrinfo#to_sockaddr Addrinfo#unix? Addrinfo#unix_path
require "socket"
[Addrinfo.ip("127.0.0.1"), Addrinfo.tcp("192.0.2.1", 80), Addrinfo.udp("::1", 53), Addrinfo.ip("::ffff:192.0.2.2"), Addrinfo.ip("ff02::1")].each do |a|
  p [:shape, a.ip?, a.ip_address, a.ip_port, a.ip_unpack, a.canonname, a.to_s == a.to_sockaddr]
  p [:socket, a.afamily == a.pfamily, a.protocol == Socket::IPPROTO_TCP, a.socktype == Socket::SOCK_DGRAM, a.inspect_sockaddr, a.inspect.include?("Addrinfo")]
  p [:ipv4, a.ipv4?, a.ipv4_loopback?, a.ipv4_multicast?, a.ipv4_private?]
  p [:ipv6, a.ipv6?, a.ipv6_linklocal?, a.ipv6_loopback?, a.ipv6_sitelocal?, a.ipv6_unique_local?, a.ipv6_unspecified?]
  p [:mapping, a.ipv6_v4compat?, a.ipv6_v4mapped?, a.ipv6_to_ipv4&.ip_address]
  p [:multi, a.ipv6_multicast?, a.ipv6_mc_global?, a.ipv6_mc_linklocal?, a.ipv6_mc_nodelocal?, a.ipv6_mc_orglocal?, a.ipv6_mc_sitelocal?]
end
x = Addrinfo.unix("local.sock")
p [:unix, x.unix?, x.unix_path, x.family_addrinfo("second.sock").unix_path]
