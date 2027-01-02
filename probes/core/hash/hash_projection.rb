# targets: Hash#keys Hash#values Hash#to_a Hash#inspect Hash#to_s
h = {"x" => 4, :y => [3], :z => nil}
keys = h.keys
values = h.values
pairs = h.to_a
h[:y] << 2
h["x"] = 1
h.delete(:z)
p [:captured, keys, values, pairs]
p [:current, h.keys, h.values, h.to_a]
p [:display, h.inspect, h.to_s, {}.inspect]
