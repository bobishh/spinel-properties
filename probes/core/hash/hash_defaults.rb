# targets: Hash#default_proc= Hash#to_proc
h = Hash.new(:fallback)
h[:a] = false
lookup = h.to_proc
p [:fallback, lookup.call(:a), lookup.call(:b), h.to_a]
h.default_proc = proc { |map, key| map[key] = map.length * 10 }
p [:live, lookup.call(:b), h[:c], h.to_a]
h.default_proc = nil
p [:cleared, h[:d], h.default_proc, h.to_a]
begin
  h.default_proc = 42
  p [:invalid, :unexpected]
rescue TypeError => e
  p [:invalid, e.class, h[:d], h.to_a]
end
