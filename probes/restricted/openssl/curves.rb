# targets: OpenSSL::PKey::EC.generate OpenSSL::PKey::EC#dsa_sign_asn1 OpenSSL::PKey::EC#dh_compute_key OpenSSL::PKey::EC#generate_key OpenSSL::PKey::EC#generate_key! OpenSSL::PKey::EC#group= OpenSSL::PKey::EC#private_key= OpenSSL::PKey::EC#public_key=
require "openssl"

client = OpenSSL::PKey::EC.generate("prime256v1")
server = OpenSSL::PKey::EC.generate("prime256v1")
digest = OpenSSL::Digest.digest("SHA256", "maple")
signature = client.dsa_sign_asn1(digest)
peer = OpenSSL::PKey.read(client.public_to_der)
p [peer.dsa_verify_asn1(digest, signature),
   client.dh_compute_key(server.public_key) == server.derive(peer)]

begin
  client.generate_key
rescue OpenSSL::PKey::PKeyError => e
  p [:generate_key, e.class]
end
begin
  client.generate_key!
rescue OpenSSL::PKey::PKeyError => e
  p [:generate_key!, e.class]
end
begin
  client.group = client.group
rescue OpenSSL::PKey::PKeyError => e
  p [:group, e.class]
end
begin
  client.private_key = client.private_key
rescue OpenSSL::PKey::PKeyError => e
  p [:private_key, e.class]
end
begin
  client.public_key = client.public_key
rescue OpenSSL::PKey::PKeyError => e
  p [:public_key, e.class]
end
