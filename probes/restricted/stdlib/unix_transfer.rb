# targets: UNIXSocket#recv_io UNIXSocket#send_io
require "socket"
UNIXSocket.pair do |left, right|
  File.open(__FILE__, "rb") do |source|
    p left.send_io(source)
    duplicate = right.recv_io
    begin
      p [duplicate.read(2), source.pos, duplicate.closed?]
    ensure
      duplicate.close
    end
    p [source.closed?, duplicate.closed?]
  end
end
