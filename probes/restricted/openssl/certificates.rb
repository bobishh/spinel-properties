# targets: OpenSSL::X509::Store#set_default_paths OpenSSL::X509::Certificate#sign OpenSSL::X509::Certificate#check_private_key OpenSSL::X509::CRL#sign OpenSSL::X509::CRL#to_der OpenSSL::X509::CRL#to_pem OpenSSL::X509::CRL#== OpenSSL::X509::CRL#to_s OpenSSL::X509::CRL#signature_algorithm OpenSSL::X509::CRL#verify OpenSSL::X509::Store#add_crl OpenSSL::PKCS12.create OpenSSL::PKCS12#set_mac OpenSSL::PKCS12#to_der OpenSSL::PKCS12#certificate OpenSSL::PKCS12#ca_certs OpenSSL::PKCS12#key OpenSSL::PKCS7.sign OpenSSL::PKCS7#add_crl OpenSSL::PKCS7.encrypt OpenSSL::PKCS7#decrypt OpenSSL::OCSP::Request#sign OpenSSL::OCSP::BasicResponse#sign OpenSSL::OCSP::BasicResponse#to_der OpenSSL::OCSP::BasicResponse#verify OpenSSL::Timestamp::Factory#create_timestamp OpenSSL::Timestamp::Response#verify
require "openssl"

# Keep default trust lookups inside the empty worker directory.
ENV["SSL_CERT_FILE"] = File.expand_path("empty-trust.pem")
ENV["SSL_CERT_DIR"] = Dir.pwd
store = OpenSSL::X509::Store.new
store.set_default_paths

def issue(name, serial, key, issuer, signer, purpose)
  cert = OpenSSL::X509::Certificate.new
  cert.version = 2
  cert.serial = serial
  cert.subject = OpenSSL::X509::Name.parse("/CN=#{name}")
  cert.issuer = issuer ? issuer.subject : cert.subject
  cert.public_key = key.public_key
  cert.not_before = Time.now - 3600
  cert.not_after = Time.now + 3600
  factory = OpenSSL::X509::ExtensionFactory.new
  factory.subject_certificate = cert
  factory.issuer_certificate = issuer || cert
  constraints = issuer ? "CA:FALSE" : "CA:TRUE"
  usage = issuer ? "digitalSignature,keyEncipherment" : "digitalSignature,keyCertSign,cRLSign"
  usage = "digitalSignature" if purpose == "timeStamping"
  cert.add_extension(factory.create_extension("basicConstraints", constraints, true))
  cert.add_extension(factory.create_extension("keyUsage", usage, true))
  cert.add_extension(factory.create_extension("subjectKeyIdentifier", "hash"))
  cert.add_extension(factory.create_extension("authorityKeyIdentifier", "keyid:always"))
  cert.add_extension(factory.create_extension("extendedKeyUsage", purpose, true)) if purpose
  cert.sign(signer, OpenSSL::Digest.new("SHA256"))
  cert
end

root_key = OpenSSL::PKey::RSA.generate(2048)
root = issue("Garden", 1, root_key, nil, root_key, nil)
key = OpenSSL::PKey::RSA.generate(2048)
cert = issue("Maple", 2, key, root, root_key, "emailProtection")
p [cert.check_private_key(key), cert.check_private_key(root_key), store.verify(cert)]
store.add_cert(root)
p store.verify(cert)

crl = OpenSSL::X509::CRL.new
crl.issuer = root.subject
crl.version = 1
crl.last_update = Time.now - 60
crl.next_update = Time.now + 600
crl.sign(root_key, OpenSSL::Digest.new("SHA256"))
der = crl.to_der
pem = crl.to_pem
parsed = OpenSSL::X509::CRL.new(der)
p [crl == parsed, crl.to_s == pem, OpenSSL::X509::CRL.new(pem).to_der == der,
   parsed.signature_algorithm, parsed.verify(root.public_key)]
store.add_crl(parsed)
store.flags = OpenSSL::X509::V_FLAG_CRL_CHECK
p store.verify(cert)

password = OpenSSL::Random.random_bytes(32).unpack1("H*")
archive = OpenSSL::PKCS12.create(password, "maple", key, cert, [root], "AES-256-CBC", "AES-256-CBC", 100000, 100000)
archive.set_mac(password, nil, 100000, "SHA256")
copy = OpenSSL::PKCS12.new(archive.to_der, password)
p [copy.certificate == cert, copy.ca_certs == [root], cert.check_private_key(copy.key)]

message = "maple"
signed = OpenSSL::PKCS7.sign(cert, key, message, [root])
signed.add_crl(crl)
checked = OpenSSL::PKCS7.new(signed.to_der)
p [checked.verify([], store), checked.data == message, checked.crls == [crl]]
envelope = OpenSSL::PKCS7.encrypt([cert], message, OpenSSL::Cipher.new("AES-256-CBC"))
p OpenSSL::PKCS7.new(envelope.to_der).decrypt(key, cert) == message

ocsp = OpenSSL::OCSP
id = ocsp::CertificateId.new(cert, root, OpenSSL::Digest.new("SHA256"))
request = ocsp::Request.new
request.add_certid(id)
request.add_nonce
request.sign(root, root_key, [], 0, OpenSSL::Digest.new("SHA256"))
p [request.signed?, request.verify([], store)]
response = ocsp::BasicResponse.new
response.copy_nonce(request)
response.add_status(id, ocsp::V_CERTSTATUS_GOOD, 0, nil, Time.now - 60, Time.now + 600, [])
response.sign(root, root_key, [], 0, OpenSSL::Digest.new("SHA256"))
reply = ocsp::BasicResponse.new(response.to_der)
p [reply.verify([], store), request.check_nonce(reply), reply.find_response(id).cert_status]

ts = OpenSSL::Timestamp
tsa_key = OpenSSL::PKey::RSA.generate(2048)
tsa = issue("Clock", 3, tsa_key, root, root_key, "timeStamping")
factory = ts::Factory.new
factory.allowed_digests = ["SHA256"]
factory.default_policy_id = "1.2.3.4.5"
factory.serial_number = 17
factory.gen_time = Time.now
stamp = ts::Request.new
stamp.algorithm = "SHA256"
stamp.message_imprint = OpenSSL::Digest.digest("SHA256", message)
stamp.nonce = 7
stamp.cert_requested = true
token = factory.create_timestamp(tsa_key, tsa, stamp)
result = ts::Response.new(token.to_der)
p [result.status.to_i, !!result.verify(stamp, store), result.token_info.message_imprint == stamp.message_imprint]
