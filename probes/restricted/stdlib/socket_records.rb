# targets: Socket::AncillaryData#ip_pktinfo Socket::AncillaryData#ipv6_pktinfo Socket::AncillaryData#ipv6_pktinfo_addr Socket::AncillaryData#ipv6_pktinfo_ifindex Socket::AncillaryData#timestamp Socket::AncillaryData#unix_rights Socket::AncillaryData.ip_pktinfo Socket::AncillaryData.ipv6_pktinfo Socket::AncillaryData.unix_rights
require "socket"
records = Socket::AncillaryData
ip4 = records.ip_pktinfo(Addrinfo.ip("127.0.0.1"), 0)
p ip4.ip_pktinfo.map { |item| item.is_a?(Addrinfo) ? item.ip_address : item }
ip6 = records.ipv6_pktinfo(Addrinfo.ip("::1"), 0)
p [ip6.ipv6_pktinfo.first.ip_address, ip6.ipv6_pktinfo_addr.ip_address, ip6.ipv6_pktinfo_ifindex]
stamp = records.new(:INET, :SOCKET, :TIMESTAMP, [123, 45].pack("l!l!")).timestamp
p [stamp.to_i, stamp.usec]
File.open(__FILE__, "rb") do |io|
  rights = records.unix_rights(io)
  p [rights.unix_rights.length, rights.unix_rights.first == io]
end
