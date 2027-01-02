# targets: Socket::AncillaryData.int Socket::AncillaryData#int Socket::AncillaryData#data Socket::AncillaryData#family Socket::AncillaryData#level Socket::AncillaryData#type Socket::AncillaryData#cmsg_is? Socket::AncillaryData#inspect
require "socket"
[0,42].each do |value|
  c = Socket::AncillaryData.int(:INET, :IP, :TTL, value)
  p [:value, c.int, c.data.bytesize, c.family == Socket::AF_INET, c.level == Socket::IPPROTO_IP, c.type == Socket::IP_TTL]
  p [:kind, c.cmsg_is?(:IP, :TTL), c.inspect.include?("AncillaryData")]
end
