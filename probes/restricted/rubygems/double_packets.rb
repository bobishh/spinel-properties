# targets: Gem::Resolv::DNS::Requester::ConnectedUDP::Sender#send Gem::Resolv::DNS::Requester::ConnectedUDP::Sender#data Gem::Resolv::DNS::Requester::UnconnectedUDP::Sender#send Gem::Resolv::DNS::Requester::UnconnectedUDP::Sender#data Gem::Resolv::DNS::Requester::TCP::Sender#send Gem::Resolv::DNS::Requester::TCP::Sender#data Gem::Resolv::DNS::Requester#request
require "rubygems"
require "rubygems/vendor/resolv/lib/resolv"
require "stringio"
class PacketSink
  attr_reader :messages
  def initialize
    @messages = []
  end
  def send(payload,flags,*dest)
    @messages << [Gem::Resolv::DNS::Message.decode(payload).id,flags,dest]
    payload.bytesize
  end
end
r = Gem::Resolv::DNS::Requester
msg = Gem::Resolv::DNS::Message.new(17)
msg.add_question("example.invalid.",Gem::Resolv::DNS::Resource::IN::A)
sink = PacketSink.new
one = r::ConnectedUDP::Sender.new(msg.encode,"connected",sink)
two = r::UnconnectedUDP::Sender.new(msg.encode,"unconnected",sink,"192.0.2.1",53)
buf = StringIO.new
three = r::TCP::Sender.new(msg.encode,"stream",buf)
[one,two,three].each do |sender|
  sender.send
  p sender.data
end
p sink.messages,buf.string == msg.encode
requester = r.new
begin
  requester.request(one,0) # outcome double:Gem::Resolv::ResolvTimeout
rescue Gem::Resolv::ResolvTimeout => ex
  p ex.class.name,sink.messages.length
end
