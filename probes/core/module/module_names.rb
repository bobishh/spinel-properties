# targets: Module#freeze Module#inspect Module#name Module#set_temporary_name Module#to_s
m = Module.new
p [:anonymous, m.name, m.inspect.start_with?("#<Module:"), m.to_s == m.inspect]
p [:temporary, m.set_temporary_name("sample module").equal?(m), m.name, m.inspect, m.to_s]
module NameRoot; end
NameRoot.const_set(:Real, m)
p [:named, m.name, m.inspect, m.to_s, m.freeze.equal?(m)]
begin
  m.const_set(:Extra, 1)
rescue FrozenError => e
  p [:frozen, e.class]
end
