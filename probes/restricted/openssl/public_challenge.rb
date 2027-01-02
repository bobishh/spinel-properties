# targets: OpenSSL::Netscape::SPKI#challenge OpenSSL::Netscape::SPKI#challenge= OpenSSL::Netscape::SPKI#public_key OpenSSL::Netscape::SPKI#public_key= OpenSSL::Netscape::SPKI#to_der OpenSSL::Netscape::SPKI#to_pem OpenSSL::Netscape::SPKI#to_s OpenSSL::Netscape::SPKI#to_text
require "openssl"

# Public request from the Netscape specification, as used by Ruby's test_ns_spki.rb.
encoded = "MIHFMHEwXDANBgkqhkiG9w0BAQEFAANLADBIAkEAnX0TILJrOMUue+PtwBRE6XfV" \
          "WtKQbsshxk5ZhcUwcwyvcnIq9b82QhJdoACdD34rqfCAIND46fXKQUnb0mvKzQID" \
          "AQABFhFNb3ppbGxhSXNNeUZyaWVuZDANBgkqhkiG9w0BAQQFAANBAAKv2Eex2n/S" \
          "r/7iJNroWlSzSMtTiQTEB+ADWHGj9u1xrUrOilq/o2cuQxIfZcNZkYAkWP4DubqW" \
          "i0//rgBvmco="
request = OpenSSL::Netscape::SPKI.new(encoded)
p [request.challenge, request.to_der == encoded.unpack1("m0"), request.to_text.include?(request.challenge)]
p [request.to_pem == encoded, request.to_s == request.to_pem]
draft = OpenSSL::Netscape::SPKI.new
draft.challenge = "Maple"
draft.public_key = request.public_key
p [draft.challenge, draft.public_key.compare?(request.public_key)]
