# targets: SecureRandom.bytes SecureRandom.gen_random
require "securerandom"
[0, 4, 17].each do |size|
  p [SecureRandom.bytes(size).bytesize, SecureRandom.instance_exec(size) { |n| gen_random(n) }.encoding.name]
end
