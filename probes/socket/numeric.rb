# targets: Socket.getaddrinfo Socket.getnameinfo Addrinfo.getaddrinfo Addrinfo.foreach Addrinfo#getnameinfo Addrinfo#marshal_dump Addrinfo#marshal_load
require "socket"

numeric = Socket::AI_NUMERICHOST | Socket::AI_NUMERICSERV
names = Socket::NI_NUMERICHOST | Socket::NI_NUMERICSERV
[["192.0.2.1", :INET], ["2001:db8::2", :INET6]].each do |host, family|
  entries = Socket.getaddrinfo(host, 4321, family, :DGRAM, 0, numeric, :numeric)
  p [:rows, entries.map { |v| v.take(4) }]
  Addrinfo.foreach(host, 4321, family, :DGRAM, 0, numeric) do |addr|
    p [:numeric, addr.getnameinfo(names), Socket.getnameinfo(addr.to_sockaddr, names)]
  end
  addr = Addrinfo.getaddrinfo(host, 4321, family, :STREAM, 0, numeric).first
  fields = addr.marshal_dump
  copy = Addrinfo.allocate
  copy.marshal_load(fields)
  p [:round_trip, fields.take(2), copy.ip_unpack, copy.socktype == addr.socktype, copy.protocol == addr.protocol]
end
begin
  Addrinfo.getaddrinfo("192.0.2.1", 4321, :INET6, :DGRAM, 0, numeric)
rescue SocketError => e
  p [:wrong_family, e.class]
end
