# targets: Socket::Option.bool Socket::Option.byte Socket::Option.int Socket::Option.ipv4_multicast_loop Socket::Option.ipv4_multicast_ttl Socket::Option.linger Socket::Option#bool Socket::Option#byte Socket::Option#data Socket::Option#family Socket::Option#inspect Socket::Option#int Socket::Option#ipv4_multicast_loop Socket::Option#ipv4_multicast_ttl Socket::Option#level Socket::Option#linger Socket::Option#optname Socket::Option#to_s Socket::Option#unpack
require "socket"
k = Socket::Option
[false,true].each do |value|
  opt = k.bool(:INET, :SOCKET, :KEEPALIVE, value)
  p [:flag, opt.bool, opt.family == Socket::AF_INET, opt.level == Socket::SOL_SOCKET, opt.optname == Socket::SO_KEEPALIVE]
  p [:binary, opt.to_s == opt.data, opt.unpack("i"), opt.inspect.include?("KEEPALIVE")]
  p [:linger, k.linger(value, 2).linger]
end
p [:int, k.int(:INET, :SOCKET, :RCVBUF, 42).int, k.byte(:INET, :IP, :MULTICAST_TTL, 3).byte]
p [:multi, k.ipv4_multicast_loop(1).ipv4_multicast_loop, k.ipv4_multicast_ttl(4).ipv4_multicast_ttl]
