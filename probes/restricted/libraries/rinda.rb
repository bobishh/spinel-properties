# targets: Rinda::RingFinger#lookup_ring Rinda::RingFinger#lookup_ring_any Rinda::RingFinger#make_socket Rinda::RingFinger#send_message Rinda::RingServer#do_reply Rinda::RingServer#do_write Rinda::RingServer#make_socket Rinda::RingServer#reply_service Rinda::RingServer#shutdown Rinda::RingServer#write_services Rinda::WaitTemplateEntry#wait
require "rinda/ring"
require "rinda/tuplespace"
class LocalRegistry < Rinda::RingServer
  def initialize(space)
    @ts=space
    @sockets=[]
    @w_services=[]
    @renewer=Rinda::RingServer::Renewer.new
    @port=0
    @r_service=Struct.new(:kill,:join).new(nil,nil)
  end
end
space=Rinda::TupleSpace.new
server=LocalRegistry.new(space)
p server.write_services
server.do_write(Marshal.dump([[:item,2],nil])).join
p space.take([:item,2],0)
events=[]
space.write([:lookup_ring,->(ts){events << ts.equal?(space)}])
server.do_reply.join
p events
class OneReply < Rinda::RingServer
  def do_reply
    Thread.exit
  end
end
p OneReply.allocate.reply_service.join.alive?
class FakeSocket
  def send(data,flags)
    data.bytesize
  end
  def bind(addr)
    nil
  end
  def setsockopt(*args)
  end
  def connect(addr)
  end
  def close
    true
  end
end
def Socket.new(*args)
  FakeSocket.new
end
p server.make_socket("127.0.0.1").class
p server.shutdown
finger=Rinda::RingFinger.new([],0)
p finger.make_socket("127.0.0.1").class
p finger.send_message("127.0.0.1","abc")
class DemoFinger < Rinda::RingFinger
  def lookup_ring(timeout)
    yield :registered
  end
end
p DemoFinger.new([],0).lookup_ring_any(0)
def DRbObject.new(block)
  :callback
end
finger.lookup_ring(0) { raise }
p finger.to_a
class LocalMonitor
  def new_cond
    self
  end
  def wait
    :awake
  end
end
p Rinda::WaitTemplateEntry.new(LocalMonitor.new,[:item]).wait
