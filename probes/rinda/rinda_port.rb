# targets: Rinda::TupleSpaceProxy::Port#close Rinda::TupleSpaceProxy::Port#push Rinda::TupleSpaceProxy::Port#value Rinda::TupleSpaceProxy::Port.deliver
require "rinda/rinda"
k = Rinda::TupleSpaceProxy::Port
p [:deliver, k.deliver { |port| port.push([:a, false]) }]
p [:empty, k.deliver { |port| port.value }]
port = k.new
port.push(1)
port.close
begin
  port.push(2)
rescue RuntimeError => e
  p [:closed, e.message, port.value]
end
