# targets: OpenSSL::PKey::RSA.generate OpenSSL::PKey::PKey#encrypt OpenSSL::PKey::PKey#decrypt OpenSSL::PKey::RSA#public_encrypt OpenSSL::PKey::RSA#private_decrypt OpenSSL::PKey::RSA#sign_pss OpenSSL::PKey::RSA#verify_pss OpenSSL::PKey::PKey#sign_raw OpenSSL::PKey::RSA#private_encrypt OpenSSL::PKey::RSA#public_decrypt OpenSSL::PKey::RSA#set_key OpenSSL::PKey::RSA#set_factors OpenSSL::PKey::RSA#set_crt_params
require "openssl"

pair = OpenSSL::PKey::RSA.generate(2048)
public_key = pair.public_key
message = "maple"
oaep = {"rsa_padding_mode" => "oaep", "rsa_oaep_md" => "sha256", "rsa_mgf1_md" => "sha256"}
packet = public_key.encrypt(message, oaep)
p pair.decrypt(packet, oaep) == message
legacy = public_key.public_encrypt(message, OpenSSL::PKey::RSA::PKCS1_OAEP_PADDING)
p pair.private_decrypt(legacy, OpenSSL::PKey::RSA::PKCS1_OAEP_PADDING) == message

signature = pair.sign_pss("SHA256", message, salt_length: :digest, mgf1_hash: "SHA256")
p public_key.verify_pss("SHA256", signature, message, salt_length: :auto, mgf1_hash: "SHA256")
digest = OpenSSL::Digest.digest("SHA256", message)
signed = pair.sign_raw("SHA256", digest)
p public_key.verify_raw("SHA256", signed, digest)
# The legacy methods sign and recover a SHA-256 DigestInfo.
info = OpenSSL::ASN1.Sequence([
  OpenSSL::ASN1.Sequence([OpenSSL::ASN1.ObjectId("SHA256"), OpenSSL::ASN1.Null(nil)]),
  OpenSSL::ASN1.OctetString(digest)
]).to_der
legacy_signature = pair.private_encrypt(info)
p [legacy_signature == signed, public_key.public_decrypt(legacy_signature) == info,
   public_key.verify("SHA256", legacy_signature, message)]

begin
  pair.set_key(pair.n, pair.e, pair.d)
rescue OpenSSL::PKey::PKeyError => e
  p [:set_key, e.class]
end
begin
  pair.set_factors(pair.p, pair.q)
rescue OpenSSL::PKey::PKeyError => e
  p [:set_factors, e.class]
end
begin
  pair.set_crt_params(pair.dmp1, pair.dmq1, pair.iqmp)
rescue OpenSSL::PKey::PKeyError => e
  p [:set_crt_params, e.class]
end
