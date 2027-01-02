# targets: Ractor#send Ractor#<< Ractor.receive Ractor.recv Ractor#close
owner = Ractor.current
p [:queued, owner.send(nil).equal?(owner), (owner << :second).equal?(owner)]
p [:received, Ractor.receive, Ractor.recv]
owner.close
begin
  owner.send(:late)
rescue Ractor::ClosedError => e
  p [:closed, e.class]
end
