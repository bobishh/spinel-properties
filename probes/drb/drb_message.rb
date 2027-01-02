# targets: DRb::DRbMessage#dump DRb::DRbMessage#load DRb::DRbMessage#recv_reply DRb::DRbMessage#send_reply DRb::DRbMessage#send_request
require "drb"
require "stringio"
m = DRb::DRbMessage.new(load_limit: 1024, argc_limit: 4)
data = ["x", 1, nil]
io = StringIO.new(m.dump(data))
p [:round, m.load(io)]
begin
  m.load(io)
rescue DRb::DRbConnError => e
  p [:end, e.message]
end
io = StringIO.new
m.send_reply(io, true, data)
io.rewind
p [:reply, m.recv_reply(io)]
ref = Struct.new(:__drbref).new(nil)
buffer = StringIO.new
m.send_request(buffer, ref, :size, [], nil)
buffer.rewind
p [:fields, m.load(buffer), m.load(buffer), m.load(buffer), m.load(buffer)]
