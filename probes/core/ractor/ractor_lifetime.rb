# targets: Ractor.new Ractor#join Ractor#value Ractor#monitor Ractor#unmonitor Ractor.select
worker = Ractor.new(7) { |n| n * 3 }
p [:joined, worker.join.equal?(worker), worker.value]
port = Ractor::Port.new
other = Ractor::Port.new
worker.monitor(port)
selected, event = Ractor.select(other, port)
p [:completion, selected.equal?(port), event]
worker.unmonitor(port)
port.close
other.close
p [:repeat, worker.join.equal?(worker), worker.value]
