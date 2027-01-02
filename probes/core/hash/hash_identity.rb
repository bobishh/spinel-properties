# targets: Hash#== Hash#eql? Hash#hash Hash#deconstruct_keys Hash#to_h Hash#to_hash
first = {a: 1, b: [2]}
second = {b: [2], a: 1}
p [:reordered, first == second, first.eql?(second), first.hash == second.hash]
second[:a] = 1.0
p [:numeric, first == second, first.eql?(second)]
p [:convert, first.to_h.equal?(first), first.to_hash.equal?(first)]
p [:keys, first.deconstruct_keys([:a]).equal?(first), first.deconstruct_keys(nil).to_a]
p [:map, first.to_h { |k, v| [v, k] }.to_a]
