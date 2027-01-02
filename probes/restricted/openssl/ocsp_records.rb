# targets: OpenSSL::OCSP::BasicResponse#add_nonce OpenSSL::OCSP::BasicResponse#add_status OpenSSL::OCSP::BasicResponse#copy_nonce OpenSSL::OCSP::BasicResponse#find_response OpenSSL::OCSP::BasicResponse#responses OpenSSL::OCSP::BasicResponse#status OpenSSL::OCSP::CertificateId#cmp OpenSSL::OCSP::CertificateId#cmp_issuer OpenSSL::OCSP::CertificateId#hash_algorithm OpenSSL::OCSP::CertificateId#issuer_key_hash OpenSSL::OCSP::CertificateId#issuer_name_hash OpenSSL::OCSP::CertificateId#serial OpenSSL::OCSP::CertificateId#to_der OpenSSL::OCSP::Request#add_certid OpenSSL::OCSP::Request#add_nonce OpenSSL::OCSP::Request#certid OpenSSL::OCSP::Request#check_nonce OpenSSL::OCSP::Request#signed? OpenSSL::OCSP::Request#to_der OpenSSL::OCSP::Response.create OpenSSL::OCSP::Response#basic OpenSSL::OCSP::Response#status OpenSSL::OCSP::Response#status_string OpenSSL::OCSP::Response#to_der OpenSSL::OCSP::SingleResponse#cert_status OpenSSL::OCSP::SingleResponse#certid OpenSSL::OCSP::SingleResponse#check_validity OpenSSL::OCSP::SingleResponse#extensions OpenSSL::OCSP::SingleResponse#next_update OpenSSL::OCSP::SingleResponse#revocation_reason OpenSSL::OCSP::SingleResponse#revocation_time OpenSSL::OCSP::SingleResponse#this_update OpenSSL::OCSP::SingleResponse#to_der OpenSSL::OCSP::Request#verify
require "openssl"

# SPKI from Ruby's test/openssl/test_pkey_ec.rb.
pem = <<~PEM
  -----BEGIN PUBLIC KEY-----
  MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEFglk2c+oVUIKQ64eZG9bhLNPWB7l
  SZ/ArK41eGy5wAzU/0G51XttCeBUl+MahZtn9fO1JKdF4qJmS39dXnpENg==
  -----END PUBLIC KEY-----
PEM
key = OpenSSL::PKey.read(pem)
issuer = OpenSSL::X509::Certificate.new
issuer.subject = OpenSSL::X509::Name.parse("/CN=Garden")
issuer.public_key = key
cert = OpenSSL::X509::Certificate.new
cert.issuer = issuer.subject
cert.serial = 23
ocsp = OpenSSL::OCSP
id = ocsp::CertificateId.new(cert, issuer, OpenSSL::Digest.new("SHA256"))
copy = ocsp::CertificateId.new(id.to_der)
p [id.cmp(copy), id.cmp_issuer(copy), id.serial.to_i, id.hash_algorithm]
p [id.issuer_name_hash, id.issuer_key_hash]

request = ocsp::Request.new
request.add_certid(id)
request.add_nonce("maple")
parsed = ocsp::Request.new(request.to_der)
p [parsed.signed?, parsed.certid.first.cmp(id), parsed.verify([], OpenSSL::X509::Store.new)]

answer = ocsp::BasicResponse.new
answer.copy_nonce(parsed)
other = ocsp::BasicResponse.new
other.add_nonce("elm")
p [parsed.check_nonce(answer), parsed.check_nonce(other)]
now = Time.utc(2020, 1, 1)
answer.add_status(id, ocsp::V_CERTSTATUS_REVOKED, ocsp::REVOKED_STATUS_SUPERSEDED,
                  now - 600, now, now + 600, [])
row = answer.find_response(id)
p [answer.responses.length, answer.status.first[1], row.cert_status, row.certid.cmp(id)]
p [row.revocation_time.to_i, row.revocation_reason, row.this_update.to_i,
   row.next_update.to_i, row.extensions, row.check_validity]
p ocsp::SingleResponse.new(row.to_der).certid.cmp(id)

response = ocsp::Response.create(ocsp::RESPONSE_STATUS_TRYLATER, nil)
decoded = ocsp::Response.new(response.to_der)
p [decoded.status, decoded.status_string, decoded.basic]
