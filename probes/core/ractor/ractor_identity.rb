# targets: Ractor.current Ractor.main Ractor.main? Ractor.count Ractor#name Ractor#inspect Ractor#to_s Ractor#default_port
r = Ractor.current
p [:main, r.equal?(Ractor.main), Ractor.main?, Ractor.count >= 1, r.name]
p [:description, r.inspect.include?("Ractor"), r.to_s == r.inspect, r.default_port.class]
