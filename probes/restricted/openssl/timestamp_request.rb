# targets: OpenSSL::Timestamp::Request#algorithm OpenSSL::Timestamp::Request#algorithm= OpenSSL::Timestamp::Request#cert_requested= OpenSSL::Timestamp::Request#cert_requested? OpenSSL::Timestamp::Request#message_imprint OpenSSL::Timestamp::Request#message_imprint= OpenSSL::Timestamp::Request#nonce OpenSSL::Timestamp::Request#nonce= OpenSSL::Timestamp::Request#policy_id OpenSSL::Timestamp::Request#policy_id= OpenSSL::Timestamp::Request#to_der OpenSSL::Timestamp::Request#to_text OpenSSL::Timestamp::Request#version OpenSSL::Timestamp::Request#version= OpenSSL::Timestamp::Factory#additional_certs OpenSSL::Timestamp::Factory#additional_certs= OpenSSL::Timestamp::Factory#allowed_digests OpenSSL::Timestamp::Factory#allowed_digests= OpenSSL::Timestamp::Factory#default_policy_id OpenSSL::Timestamp::Factory#default_policy_id= OpenSSL::Timestamp::Factory#gen_time OpenSSL::Timestamp::Factory#gen_time= OpenSSL::Timestamp::Factory#serial_number OpenSSL::Timestamp::Factory#serial_number= OpenSSL::Timestamp::TokenInfo#algorithm OpenSSL::Timestamp::TokenInfo#gen_time OpenSSL::Timestamp::TokenInfo#message_imprint OpenSSL::Timestamp::TokenInfo#nonce OpenSSL::Timestamp::TokenInfo#ordering OpenSSL::Timestamp::TokenInfo#policy_id OpenSSL::Timestamp::TokenInfo#serial_number OpenSSL::Timestamp::TokenInfo#to_der OpenSSL::Timestamp::TokenInfo#to_text OpenSSL::Timestamp::TokenInfo#version
require "openssl"

ts = OpenSSL::Timestamp
factory = ts::Factory.new
factory.additional_certs = []
factory.allowed_digests = ["SHA256"]
factory.default_policy_id = "1.2.3.4.5"
factory.serial_number = 17
factory.gen_time = Time.utc(2024, 1, 2, 3, 4, 5)
p [factory.additional_certs, factory.allowed_digests, factory.default_policy_id,
   factory.serial_number, factory.gen_time.to_i]

request = ts::Request.new
request.version = 1
request.algorithm = "SHA256"
request.message_imprint = OpenSSL::Digest.digest("SHA256", "maple")
request.policy_id = factory.default_policy_id
request.nonce = 7
request.cert_requested = true
copy = ts::Request.new(request.to_der)
p [copy.version, copy.algorithm, copy.message_imprint == request.message_imprint,
   copy.policy_id, copy.nonce.to_i, copy.cert_requested?, copy.to_text.include?("sha256")]

asn = OpenSSL::ASN1
imprint = asn.decode(request.to_der).value[1]
encoded = asn.Sequence([
  asn.Integer(copy.version), asn.ObjectId(copy.policy_id), imprint,
  asn.Integer(factory.serial_number), asn.GeneralizedTime(factory.gen_time),
  asn.Boolean(true), asn.Integer(copy.nonce)
]).to_der
info = ts::TokenInfo.new(encoded)
p [info.algorithm, info.gen_time.to_i, info.message_imprint == request.message_imprint,
   info.nonce.to_i, info.ordering, info.policy_id, info.serial_number.to_i,
   info.to_der == encoded, info.to_text.include?("sha256"), info.version]
