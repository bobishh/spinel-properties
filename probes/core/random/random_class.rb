# targets: Random.bytes Random.new_seed Random.rand Random.seed Random.srand Random.urandom
p [:new_seed, Random.new_seed.is_a?(Integer)]
Random.srand(37)
a = Random.rand(20)
bytes = Random.bytes(8)
p [:seed, Random.seed, Random.srand(37)]
p [:replay, Random.rand(20) == a, Random.bytes(8) == bytes, bytes.encoding.name, bytes.bytesize]
p [:empty, Random.bytes(0).bytes, Random.urandom(0).bytes, Random.urandom(4).bytesize]
begin
  p [:invalid, Random.rand(0)]
rescue ArgumentError => e
  p [:invalid, e.class]
end
