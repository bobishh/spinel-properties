# targets: Set#<< Set#add Set#clear Set#compare_by_identity Set#compare_by_identity? Set#delete Set#replace Set#reset
a = +"x"
b = +"x"
s = Set.new
p [:value, s.add(a).equal?(s), (s << b).size, s.compare_by_identity?]
s.clear
p [:identity, s.compare_by_identity.equal?(s), s.compare_by_identity?]
s << a << b
p [:distinct, s.size, s.delete(+"x").size, s.delete(a).size]
p [:replace, s.replace([b, b]).equal?(s), s.size, s.clear.empty?]
key = [1]
keys = Set[key]
key << 2
p [:reset, keys.reset.equal?(keys), keys.include?([1, 2])]
