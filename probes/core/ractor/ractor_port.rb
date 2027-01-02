# targets: Ractor::Port#receive Ractor::Port#<< Ractor::Port#close Ractor::Port#closed? Ractor::Port#inspect Ractor::Port#send
port = Ractor::Port.new
p [:before, port.closed?, port.inspect.include?("Port")]
p [:send, port.send(1).equal?(port), (port << 2).equal?(port)]
port.close
p [:closed, port.closed?]
begin
  3.times { p [:next, port.receive] }
rescue Ractor::ClosedError => e
  p [:drained, e.class]
end
begin
  port.send(3)
rescue Ractor::ClosedError => e
  p [:error, e.class]
end
