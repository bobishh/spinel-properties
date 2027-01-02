# targets: OpenSSL::Timestamp::Response#failure_info OpenSSL::Timestamp::Response#status OpenSSL::Timestamp::Response#status_text OpenSSL::Timestamp::Response#to_der OpenSSL::Timestamp::Response#to_text OpenSSL::Timestamp::Response#token OpenSSL::Timestamp::Response#token_info OpenSSL::Timestamp::Response#tsa_certificate
require "openssl"

asn = OpenSSL::ASN1
status = asn.Sequence([
  asn.Integer(2), asn.Sequence([asn.UTF8String("Bad algorithm")]), asn.BitString("\x80".b)
])
encoded = asn.Sequence([status]).to_der
response = OpenSSL::Timestamp::Response.new(encoded)
p [response.status.to_i, response.status_text, response.failure_info]
p [response.token, response.token_info, response.tsa_certificate]
p [response.to_der == encoded, response.to_text.include?("Bad algorithm")]
