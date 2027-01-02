# targets: Ractor::MovedObject#! Ractor::MovedObject#!= Ractor::MovedObject#== Ractor::MovedObject#__id__ Ractor::MovedObject#__send__ Ractor::MovedObject#equal? Ractor::MovedObject#instance_eval Ractor::MovedObject#instance_exec Ractor::MovedObject#method_missing
def attempt(label)
  p [label, yield]
rescue Ractor::MovedError => e
  p [label, e.class]
end
payload = [1, 2]
port = Ractor::Port.new
port.send(payload, move: true)
p [:received, port.receive, Ractor::MovedObject === payload]
attempt(:not) { !payload }
attempt(:equal) { payload == nil }
attempt(:different) { payload != nil }
attempt(:identity) { payload.equal?(payload) }
attempt(:id) { payload.__id__.is_a?(Integer) }
attempt(:send) { payload.__send__(:length) }
attempt(:eval) { payload.instance_eval { :called } }
attempt(:exec) { payload.instance_exec { :called } }
attempt(:missing) { payload.length }
port.close
