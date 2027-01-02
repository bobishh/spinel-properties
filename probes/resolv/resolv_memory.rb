# targets: Resolv.each_address Resolv.each_name Resolv.getaddress Resolv.getaddresses Resolv.getname Resolv.getnames Resolv::DNS#each_address Resolv::DNS#each_name Resolv::DNS#each_resource Resolv::DNS#fetch_resource Resolv::DNS#getaddress Resolv::DNS#getaddresses Resolv::DNS#getname Resolv::DNS#getnames Resolv::DNS#getresource Resolv::DNS#getresources Resolv::DNS#make_tcp_requester Resolv::DNS#make_udp_requester Resolv::DNS::Requester#close Resolv::DNS::Requester#request Resolv::DNS::Requester#sender_for Resolv::DNS::Requester::ConnectedUDP#close Resolv::DNS::Requester::ConnectedUDP#lazy_initialize Resolv::DNS::Requester::ConnectedUDP#recv_reply Resolv::DNS::Requester::ConnectedUDP#sender Resolv::DNS::Requester::ConnectedUDP::Sender#data Resolv::DNS::Requester::ConnectedUDP::Sender#send Resolv::DNS::Requester::MDNSOneShot#sender Resolv::DNS::Requester::MDNSOneShot#sender_for Resolv::DNS::Requester::TCP#close Resolv::DNS::Requester::TCP#recv_reply Resolv::DNS::Requester::TCP#sender Resolv::DNS::Requester::TCP::Sender#data Resolv::DNS::Requester::TCP::Sender#send Resolv::DNS::Requester::UnconnectedUDP#close Resolv::DNS::Requester::UnconnectedUDP#lazy_initialize Resolv::DNS::Requester::UnconnectedUDP#recv_reply Resolv::DNS::Requester::UnconnectedUDP#sender Resolv::DNS::Requester::UnconnectedUDP::Sender#data Resolv::DNS::Requester::UnconnectedUDP::Sender#send Resolv::MDNS#each_address Resolv::MDNS#make_udp_requester
require "stringio"

# The library initializes its default resolver at load time.
module FixedConfig
  def default_config_hash(*)
    { nameserver: ["192.0.2.1"], search: [], use_ipv6: false }
  end
end
class Resolv
  class DNS
    class Config
      singleton_class.prepend(FixedConfig)
    end
  end
end
require "resolv"

# Supply only the transport. Resolv builds, matches and decodes the messages.
class MemoryDatagram
  attr_writer :do_not_reverse_lookup

  def initialize(family)
    @family = family
  end

  def bind(address, port)
    @local = [address, port]
  end

  def connect(host, port)
    @peer = [host, port]
  end

  def send(bytes, flags, *destination)
    @peer = destination unless destination.empty?
    @reply = Resolv::DNS::Message.decode(bytes)
    @reply.qr = 1
    name, type = @reply.question.first
    if name.to_s == "one.invalid"
      @reply.add_answer(name, 60, type.new("192.0.2.7"))
      @reply.add_answer(name, 60, type.new("192.0.2.8"))
    elsif name.to_s == "7.2.0.192.in-addr.arpa"
      @reply.add_answer(name, 60, type.new(Resolv::DNS::Name.create("one.invalid.")))
    else
      @reply.rcode = Resolv::DNS::RCode::NXDomain
    end
    bytes.bytesize
  end

  def wait_readable(timeout)
    raise "no request" unless @reply
    self
  end

  def recv(limit)
    @reply.encode.byteslice(0, limit)
  end

  def recvfrom(limit)
    [recv(limit), ["AF_INET", @peer[1], nil, @peer[0]]]
  end

  def close
    @reply = nil
  end
end

class MemoryFrame < StringIO
  def initialize(host, port)
    super()
    binmode
  end

  def flush
    rewind
    self
  end
end

class Resolv::DNS
  UDPSocket = MemoryDatagram
  TCPSocket = MemoryFrame
end

dns = Resolv::DNS.new(Resolv::DNS::Config.default_config_hash)
Resolv::DefaultResolver.replace_resolvers([dns])
name = "one.invalid."
ip = "192.0.2.7"
type = Resolv::DNS::Resource::IN::A
p [:default, Resolv.getaddress(ip), Resolv.getaddresses("::1")]
Resolv.each_address(ip) { |address| p [:literal, address] }
p [:reverse, Resolv.getname(ip), Resolv.getnames(ip)]
Resolv.each_name(ip) { |host| p [:alias, host] }
p [:lookup, dns.getaddress(name).to_s, dns.getaddresses(name).map(&:to_s)]
dns.each_address(name) { |address| p [:address, address.to_s] }
p [:ptr, dns.getname(ip).to_s, dns.getnames(ip).map(&:to_s)]
dns.each_name(ip) { |host| p [:name, host.to_s] }
p [:first, dns.getresource(name, type).address.to_s]
p [:empty, dns.getresources("absent.invalid.", type)]
dns.each_resource(name, type) { |record| p [:record, record.address.to_s] }
dns.fetch_resource(name, type) { |reply, key| p [:answer, key.to_s, reply.answer.size] }
begin
  dns.getaddress("absent.invalid.")
rescue Resolv::ResolvError => e
  p [:missing, e.class]
end

requester = Resolv::DNS::Requester
message = Resolv::DNS::Message.new(11)
message.add_question(name, type)
p [:closed, requester.new.close]
connected = dns.make_udp_requester
p [:connected, connected.lazy_initialize.class]
sender = connected.sender(message, :first)
reply, data = connected.request(sender, 5)
p [:match, connected.sender_for(nil, reply).equal?(sender), data, reply.answer.size]
buffer = MemoryDatagram.new(:INET)
buffer.connect("192.0.2.1", 53)
buffer.send(message.encode, 0)
bytes, origin = connected.recv_reply([buffer])
p [:received, Resolv::DNS::Message.decode(bytes).id, origin, sender.data, sender.send]
connected.close

unconnected = requester::UnconnectedUDP.new(["192.0.2.1", 53])
p [:unconnected, unconnected.lazy_initialize.class]
sender = unconnected.sender(message, :second, "192.0.2.1")
p [:datagram, sender.data, sender.send]
bytes, origin = unconnected.recv_reply([buffer])
p [:source, Resolv::DNS::Message.decode(bytes).id, origin]
unconnected.close

tcp = dns.make_tcp_requester("192.0.2.1", 53)
sender = tcp.sender(message, :third)
sender.send
p [:stream, sender.data, tcp.class]
bytes, origin = tcp.recv_reply(tcp.instance_variable_get(:@socks))
frame = Resolv::DNS::Message.decode(bytes)
p [:frame, origin, frame.question.first.first.to_s, tcp.sender_for(nil, frame).equal?(sender)]
tcp.close

mdns = Resolv::MDNS.new(search: [], use_ipv6: false, nameserver_port: [["192.0.2.1", 5353]])
mdns.each_address(name) { raise "unexpected non-local record" }
mdns.lazy_initialize
once = mdns.make_udp_requester
sender = once.sender(message, :multicast, "192.0.2.1", 5353)
reply, data = once.request(sender, 5)
p [:once, data, once.sender_for(nil, reply).equal?(sender)]
once.close
