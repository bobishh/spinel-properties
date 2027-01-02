# targets: OpenSSL::X509::Request#sign OpenSSL::X509::Request#to_der OpenSSL::X509::Request#to_pem OpenSSL::X509::Request#== OpenSSL::X509::Request#to_s OpenSSL::X509::Request#signature_algorithm OpenSSL::X509::Request#verify OpenSSL::Netscape::SPKI#sign OpenSSL::Netscape::SPKI#verify
require "openssl"

key = OpenSSL::PKey::RSA.generate(2048)
public_key = key.public_key
request = OpenSSL::X509::Request.new
request.version = 0
request.subject = OpenSSL::X509::Name.parse("/CN=Maple")
request.public_key = public_key
request.sign(key, OpenSSL::Digest.new("SHA256"))
der = request.to_der
pem = request.to_pem
parsed = OpenSSL::X509::Request.new(der)
p [request == parsed, request.to_s == pem, OpenSSL::X509::Request.new(pem).to_der == der,
   parsed.signature_algorithm, parsed.verify(public_key)]
challenge = OpenSSL::Netscape::SPKI.new
challenge.challenge = "maple"
challenge.public_key = public_key
challenge.sign(key, OpenSSL::Digest.new("SHA256"))
p OpenSSL::Netscape::SPKI.new(challenge.to_der).verify(public_key)
