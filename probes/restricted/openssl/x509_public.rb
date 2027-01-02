# targets: OpenSSL::X509::Certificate#== OpenSSL::X509::Certificate.load OpenSSL::X509::Certificate.load_file OpenSSL::X509::Certificate#public_key OpenSSL::X509::Certificate#public_key= OpenSSL::X509::Certificate#signature_algorithm OpenSSL::X509::Certificate#tbs_bytes OpenSSL::X509::Certificate#to_der OpenSSL::X509::Certificate#to_pem OpenSSL::X509::Certificate#to_s OpenSSL::X509::Certificate#to_text OpenSSL::X509::Certificate#verify OpenSSL::PKey.read OpenSSL::PKey::PKey#compare? OpenSSL::PKey::PKey#inspect OpenSSL::PKey::PKey#oid OpenSSL::PKey::PKey#public_to_der OpenSSL::PKey::PKey#public_to_pem OpenSSL::PKey::PKey#to_text OpenSSL::PKey::PKey#verify OpenSSL::PKey::RSA.new OpenSSL::PKey::RSA#e OpenSSL::PKey::RSA#export OpenSSL::PKey::RSA#n OpenSSL::PKey::RSA#params OpenSSL::PKey::RSA#private? OpenSSL::PKey::RSA#public? OpenSSL::PKey::RSA#public_key OpenSSL::PKey::RSA#to_der OpenSSL::PKey::RSA#to_pem OpenSSL::PKey::RSA#to_s OpenSSL::X509::Store#add_cert OpenSSL::X509::Store#add_file OpenSSL::X509::Store#add_path OpenSSL::X509::Store#chain OpenSSL::X509::Store#error OpenSSL::X509::Store#error_string OpenSSL::X509::Store#flags= OpenSSL::X509::Store#purpose= OpenSSL::X509::Store#time= OpenSSL::X509::Store#trust= OpenSSL::X509::Store#verify OpenSSL::X509::Store#verify_callback OpenSSL::X509::Store#verify_callback= OpenSSL::X509::StoreContext#chain OpenSSL::X509::StoreContext#cleanup OpenSSL::X509::StoreContext#current_cert OpenSSL::X509::StoreContext#current_crl OpenSSL::X509::StoreContext#error OpenSSL::X509::StoreContext#error_depth OpenSSL::X509::StoreContext#error_string OpenSSL::X509::StoreContext#flags= OpenSSL::X509::StoreContext#purpose= OpenSSL::X509::StoreContext#time= OpenSSL::X509::StoreContext#trust= OpenSSL::X509::StoreContext#verify OpenSSL::PKey::PKey#verify_raw OpenSSL::PKey::PKey#verify_recover OpenSSL::PKey::RSA#d OpenSSL::PKey::RSA#dmp1 OpenSSL::PKey::RSA#dmq1 OpenSSL::PKey::RSA#iqmp OpenSSL::PKey::RSA#p OpenSSL::PKey::RSA#q OpenSSL::PKCS7#add_recipient OpenSSL::PKCS7#cipher= OpenSSL::PKCS7#recipients OpenSSL::PKCS7::RecipientInfo#issuer OpenSSL::PKCS7::RecipientInfo#serial OpenSSL::PKCS7::RecipientInfo#enc_key OpenSSL::X509::StoreContext#error=
require "openssl"

require "tmpdir"

# Public root certificate bundled in RubyGems' ssl_certs/rubygems.org/GlobalSign.pem.
pem = <<~PEM
  -----BEGIN CERTIFICATE-----
  MIIDXzCCAkegAwIBAgILBAAAAAABIVhTCKIwDQYJKoZIhvcNAQELBQAwTDEgMB4G
  A1UECxMXR2xvYmFsU2lnbiBSb290IENBIC0gUjMxEzARBgNVBAoTCkdsb2JhbFNp
  Z24xEzARBgNVBAMTCkdsb2JhbFNpZ24wHhcNMDkwMzE4MTAwMDAwWhcNMjkwMzE4
  MTAwMDAwWjBMMSAwHgYDVQQLExdHbG9iYWxTaWduIFJvb3QgQ0EgLSBSMzETMBEG
  A1UEChMKR2xvYmFsU2lnbjETMBEGA1UEAxMKR2xvYmFsU2lnbjCCASIwDQYJKoZI
  hvcNAQEBBQADggEPADCCAQoCggEBAMwldpB5BngiFvXAg7aEyiie/QV2EcWtiHL8
  RgJDx7KKnQRfJMsuS+FggkbhUqsMgUdwbN1k0ev1LKMPgj0MK66X17YUhhB5uzsT
  gHeMCOFJ0mpiLx9e+pZo34knlTifBtc+ycsmWQ1z3rDI6SYOgxXG71uL0gRgykmm
  KPZpO/bLyCiR5Z2KYVc3rHQU3HTgOu5yLy6c+9C7v/U9AOEGM+iCK65TpjoWc4zd
  QQ4gOsC0p6Hpsk+QLjJg6VfLuQSSaGjlOCZgdbKfd/+RFO+uIEn8rUAVSNECMWEZ
  XriX7613t2Saer9fwRPvm2L7DWzgVGkWqQPabumDk3F2xmmFghcCAwEAAaNCMEAw
  DgYDVR0PAQH/BAQDAgEGMA8GA1UdEwEB/wQFMAMBAf8wHQYDVR0OBBYEFI/wS3+o
  LkUkrk1Q+mOai97i3Ru8MA0GCSqGSIb3DQEBCwUAA4IBAQBLQNvAUKr+yAzv95ZU
  RUm7lgAJQayzE4aGKAczymvmdLm6AC2upArT9fHxD4q/c2dKg8dEe3jgr25sbwMp
  jjM5RcOO5LlXbKr8EpbsU8Yt5CRsuZRj+9xTaGdWPoO4zzUhw8lo/s7awlOqzJCK
  6fBdRoyV3XpYKBovHd7NADdBj+1EbddTKJd+82cEHhXXipa0095MJ6RMG3NzdvQX
  mcIfeg7jLQitChws/zyrVQ4PkX4268NXSb7hLi18YIvDQVETI53O9zJrlAGomecs
  Mx86OyXShkDOOyyGeMlhLxS67ttVb9+E7gUJTb0o2HLO02JQZR7rkpeDMdmztcpH
  WD9f
  -----END CERTIFICATE-----
PEM
cert = OpenSSL::X509::Certificate.new(pem)
x509 = OpenSSL::X509
copy = x509::Certificate.load(cert.to_pem).first
p [copy == cert, copy.to_der == cert.to_der, cert.to_s == cert.to_pem]
p [cert.signature_algorithm, cert.to_text.include?("GlobalSign")]
public_key = cert.public_key
copy.public_key = public_key
p [cert.verify(public_key), copy.public_key.compare?(public_key)]
signature = OpenSSL::ASN1.decode(cert.to_der).value.last.value
p public_key.verify("SHA256", signature, cert.tbs_bytes)

digest = OpenSSL::Digest.digest("SHA256", cert.tbs_bytes)
p [public_key.verify_raw("SHA256", signature, digest), public_key.verify_recover("SHA256", signature) == digest]

rsa = OpenSSL::PKey::RSA.new(public_key.public_to_pem)
parsed = OpenSSL::PKey.read(public_key.public_to_der)
p [rsa.public?, rsa.private?, rsa.oid, parsed.compare?(rsa.public_key)]
p [rsa.n.num_bits, rsa.e.to_i, rsa.params["n"] == rsa.n]
p [rsa.export == rsa.to_pem, rsa.to_s == rsa.to_pem, rsa.to_der == parsed.public_to_der]
p [rsa.to_text.include?("Public-Key"), rsa.inspect.include?("RSA")]

p [rsa.d, rsa.p, rsa.q, rsa.dmp1, rsa.dmq1, rsa.iqmp].all?(&:nil?)

envelope = OpenSSL::PKCS7.new
envelope.type = :enveloped
envelope.cipher = "AES-256-CBC"
envelope.add_recipient(OpenSSL::PKCS7::RecipientInfo.new(cert))
recipient = envelope.recipients.first
p [recipient.issuer == cert.issuer, recipient.serial == cert.serial, recipient.enc_key.empty?]

store = x509::Store.new
store.time = Time.utc(2023, 1, 1)
store.flags = x509::V_FLAG_CHECK_SS_SIGNATURE
store.purpose = x509::PURPOSE_SSL_SERVER
store.trust = x509::TRUST_SSL_SERVER
observer = proc { |valid, state| valid }
store.verify_callback = observer
p [store.verify_callback.equal?(observer), store.verify(cert), store.error, store.error_string]
store.add_cert(cert)
p [store.verify(cert), store.chain.map { |item| item.serial.to_i }]
context = x509::StoreContext.new(store, cert)
context.time = Time.utc(2050, 1, 1)
context.flags = x509::V_FLAG_CHECK_SS_SIGNATURE
context.purpose = x509::PURPOSE_SSL_SERVER
context.trust = x509::TRUST_SSL_SERVER
p [context.verify, context.error, context.error_depth, context.error_string]
p [context.chain.length, context.current_cert == cert, context.current_crl]
context.error = x509::V_ERR_CERT_REJECTED
p [context.error, context.error_string]
p context.cleanup

Dir.mktmpdir do |dir|
  path = File.join(dir, "root.pem")
  File.binwrite(path, pem)
  p x509::Certificate.load_file(path) == [cert]
  local = x509::Store.new
  local.add_path(dir)
  local.add_file(path)
  local.time = Time.utc(2023, 1, 1)
  p local.verify(cert)
end
