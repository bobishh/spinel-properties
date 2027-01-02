# targets: OpenSSL::PKey::PKey#private_to_der OpenSSL::PKey::PKey#private_to_pem OpenSSL::PKey::PKey#raw_private_key OpenSSL::PKey.new_raw_private_key OpenSSL::PKey::PKey#sign
require "openssl"

pair = OpenSSL::PKey.generate_key("ED25519")
encoded = pair.private_to_der
pem = pair.private_to_pem
p [OpenSSL::PKey.read(encoded).public_to_der == pair.public_to_der,
   OpenSSL::PKey.read(pem).public_to_der == pair.public_to_der]
copy = OpenSSL::PKey.new_raw_private_key("ED25519", pair.raw_private_key)
verifier = OpenSSL::PKey.read(pair.public_to_der)
signature = copy.sign(nil, "maple")
p [verifier.verify(nil, signature, "maple"), verifier.verify(nil, signature, "elm")]
