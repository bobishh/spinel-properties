# targets: Prime::PseudoPrimeGenerator#each Prime::PseudoPrimeGenerator#next Prime::PseudoPrimeGenerator#rewind Prime::PseudoPrimeGenerator#size Prime::PseudoPrimeGenerator#succ Prime::PseudoPrimeGenerator#upper_bound Prime::PseudoPrimeGenerator#upper_bound= Prime::PseudoPrimeGenerator#with_index Prime::PseudoPrimeGenerator#with_object
require "prime"
g = Prime::Generator23.new
p [:initial, g.upper_bound, g.size]
g.upper_bound = 7
values = []
g.each { |v| values << v; break if values.size > 8 }
p [:bounded, g.upper_bound, values]
g.rewind
g.upper_bound = 7
pairs = []
g.with_index(3) { |v, i| pairs << [v, i]; break if pairs.size > 8 }
p [:index, pairs]
g.rewind
g.upper_bound = 7
acc = []
g.with_object(acc) { |v, out| out << 2 * v; break if out.size > 8 }
p [:object, acc]
g0 = Prime::PseudoPrimeGenerator.new(3)
begin
  p [:next, g0.next]
rescue NotImplementedError => e
  p [:next, e.class]
end
begin
  p [:rewind, g0.rewind]
rescue NotImplementedError => e
  p [:rewind, e.class]
end
begin
  p [:succ, g0.succ]
rescue NotImplementedError => e
  p [:succ, e.class]
end
