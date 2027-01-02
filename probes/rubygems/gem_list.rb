# targets: Gem::List#each Gem::List#prepend Gem::List#pretty_print Gem::List#tail Gem::List#tail= Gem::List#to_a Gem::List#value Gem::List#value= Gem::List.prepend
require "rubygems/util/list"
require "pp"
a = Gem::List.prepend(nil, :first)
b = a.prepend(false)
b.value = :second
p [:ends, b.value, b.tail.equal?(a), b.to_a]
b.tail = Gem::List.new(nil)
values = []
b.each { |v| values << v }
out = +""
q = PP.new(out)
b.pretty_print(q)
q.flush
p [:order, values, b.to_a, out]
