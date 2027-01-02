# targets: OpenSSL::PKey::DSA.generate OpenSSL::PKey::DSA#syssign OpenSSL::PKey::DSA#sysverify OpenSSL::PKey::DSA#set_key OpenSSL::PKey::DSA#set_pqg
require "openssl"

pair = OpenSSL::PKey::DSA.generate(2048)
digest = OpenSSL::Digest.digest("SHA256", "maple")
signature = pair.syssign(digest)
p pair.public_key.sysverify(digest, signature)

begin
  pair.set_key(pair.pub_key, pair.priv_key)
rescue OpenSSL::PKey::PKeyError => e
  p [:set_key, e.class]
end
begin
  pair.set_pqg(pair.p, pair.q, pair.g)
rescue OpenSSL::PKey::PKeyError => e
  p [:set_pqg, e.class]
end
