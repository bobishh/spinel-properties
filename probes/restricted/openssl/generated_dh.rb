# targets: OpenSSL::PKey::DH.generate
require "openssl"

pair = OpenSSL::PKey::DH.generate(2048)
p [pair.p.num_bits, pair.public?, pair.private?, pair.params_ok?]
