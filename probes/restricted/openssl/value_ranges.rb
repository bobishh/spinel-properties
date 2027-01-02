# targets: OpenSSL::BN.rand OpenSSL::BN.rand_range OpenSSL::BN.pseudo_rand OpenSSL::BN.pseudo_rand_range OpenSSL::Random.random_bytes OpenSSL::Random.pseudo_bytes
require "openssl"

# Only sizes and ranges are invariant across processes.
value = OpenSSL::BN.rand(8, 1, true)
p [value.num_bits, value.odd?, value.bit_set?(6)]
p (128..255).cover?(OpenSSL::BN.pseudo_rand(8).to_i)
p [(0...7).cover?(OpenSSL::BN.rand_range(7).to_i),
   (0...7).cover?(OpenSSL::BN.pseudo_rand_range(7).to_i)]
bytes = OpenSSL::Random.random_bytes(3)
other = OpenSSL::Random.pseudo_bytes(5)
p [bytes.bytesize, bytes.encoding.name, other.bytesize, other.encoding.name]
