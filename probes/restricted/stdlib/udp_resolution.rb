# targets: UDPSocket#bind UDPSocket#connect UDPSocket#send
require "resolv-replace"
# Record resolved arguments without creating or using a datagram socket.
def Resolv.getaddresses(name)
  ["192.0.2.1", "192.0.2.2"]
end
def Resolv.getaddress(name)
  getaddresses(name).first
end
class Datagram < UDPSocket
  def original_resolv_bind(*args)
    args
  end
  def original_resolv_connect(*args)
    args
  end
  def original_resolv_send(message, flags, address, port)
    raise Errno::EADDRNOTAVAIL if address == "192.0.2.1"
    [message, flags, address, port]
  end
end
udp = Datagram.allocate
p [udp.bind("local.invalid", 80), udp.connect("peer.invalid", 82),
   udp.send("sample", 0, "peer.invalid", 82)]
