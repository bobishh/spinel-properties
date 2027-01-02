# targets: Gem::Resolv::DNS.bind_random_port Gem::Resolv::DNS.random Gem::Resolv::DNS.allocate_request_id Gem::Resolv::DNS.free_request_id Gem::Resolv::DNS::Requester::UnconnectedUDP#lazy_initialize Gem::Resolv::DNS::Requester::UnconnectedUDP#recv_reply Gem::Resolv::DNS::Requester::UnconnectedUDP#sender Gem::Resolv::DNS::Requester::ConnectedUDP#lazy_initialize Gem::Resolv::DNS::Requester::ConnectedUDP#recv_reply Gem::Resolv::DNS::Requester::ConnectedUDP#sender Gem::Resolv::DNS::Requester::MDNSOneShot#sender Gem::Resolv::DNS::Requester::MDNSOneShot#sender_for Gem::Resolv::DNS#make_tcp_requester Gem::Resolv::DNS::Requester::TCP#recv_reply Gem::Resolv::DNS::Requester::TCP#sender Gem::Resolv::DNS::Requester::TCP#close
require "rubygems"
require "rubygems/vendor/resolv/lib/resolv"
require "stringio"
class FixtureDatagram
  attr_accessor :do_not_reverse_lookup
  def initialize(*args)
  end
  def bind(host, port)
    [host, port]
  end
  def connect(host, port)
    [host, port]
  end
  def recv(size)
    "message"
  end
  def recvfrom(size)
    ["packet", ["AF_INET", 53, "fixture", "192.0.2.1"]]
  end
  def close
    nil
  end
end
class FixtureStream < StringIO
  def initialize(host, port)
    super([4].pack("n") + "test")
  end
end
class Gem::Resolv::DNS
  UDPSocket = FixtureDatagram
  TCPSocket = FixtureStream
end
module Gem::SecureRandom
  def self.random_number(range)
    range.begin + 7
  end
end
dns = Gem::Resolv::DNS
host = "192.0.2.1"
p dns.bind_random_port(FixtureDatagram.new), dns.random(10..20)
id = dns.allocate_request_id(host, 53)
p id
dns.free_request_id(host, 53, id)
msg = dns::Message.new(7)
udp = dns::Requester::UnconnectedUDP.new([host, 53])
p udp.lazy_initialize.equal?(udp), udp.recv_reply([FixtureDatagram.new]), udp.sender(msg, :first, host).data
udp.close
connected = dns::Requester::ConnectedUDP.new(host)
p connected.lazy_initialize.equal?(connected), connected.recv_reply([FixtureDatagram.new]), connected.sender(msg, :second).data
connected.close
multi = dns::Requester::MDNSOneShot.new([host, 53])
sender = multi.sender(msg, :third, host)
p multi.sender_for(nil, msg).equal?(sender)
dns.free_request_id(host, 53, 7)
tcp = dns.new(nameserver: [host]).make_tcp_requester(host, 53)
p tcp.recv_reply([StringIO.new([4].pack("n"))]), tcp.sender(msg, :fourth).data
tcp.close
p dns::RequestID.empty?
