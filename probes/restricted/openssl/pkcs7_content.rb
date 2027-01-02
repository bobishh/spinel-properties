# targets: OpenSSL::PKCS7#add_certificate OpenSSL::PKCS7#add_data OpenSSL::PKCS7#certificates OpenSSL::PKCS7#certificates= OpenSSL::PKCS7#crls OpenSSL::PKCS7#crls= OpenSSL::PKCS7#data OpenSSL::PKCS7#data= OpenSSL::PKCS7#detached OpenSSL::PKCS7#detached= OpenSSL::PKCS7#detached? OpenSSL::PKCS7#error_string OpenSSL::PKCS7#error_string= OpenSSL::PKCS7#signers OpenSSL::PKCS7#to_der OpenSSL::PKCS7#to_pem OpenSSL::PKCS7#to_s OpenSSL::PKCS7#to_text OpenSSL::PKCS7#type OpenSSL::PKCS7#type= OpenSSL::PKCS7#verify OpenSSL::PKCS7.read_smime OpenSSL::PKCS7.write_smime OpenSSL::PKCS7::SignerInfo#issuer OpenSSL::PKCS7::SignerInfo#serial OpenSSL::PKCS7::SignerInfo#signed_time OpenSSL::PKey::EC#dsa_verify_asn1 OpenSSL::PKCS7#add_signer
require "openssl"

# Signed public message from Ruby's test/openssl/test_pkcs7.rb.
message = OpenSSL::PKCS7.new(<<~PEM)
  -----BEGIN PKCS7-----
  MIICvgYJKoZIhvcNAQcCoIICrzCCAqsCAQExDzANBglghkgBZQMEAgEFADAWBgkq
  hkiG9w0BBwGgCQQHY29udGVudKCCAQ4wggEKMIGxoAMCAQICAQEwCgYIKoZIzj0E
  AwIwDzENMAsGA1UEAwwEY2VydDAeFw0yNTA0MDIyMzAwMDFaFw0yNTA0MDMwMTAw
  MDFaMA8xDTALBgNVBAMMBGNlcnQwWTATBgcqhkjOPQIBBggqhkjOPQMBBwNCAAQW
  CWTZz6hVQgpDrh5kb1uEs09YHuVJn8CsrjV4bLnADNT/QbnVe20J4FSX4xqFm2f1
  87Ukp0XiomZLf11eekQ2MAoGCCqGSM49BAMCA0gAMEUCIEg1fDI8b3hZAArgniVk
  HeM6puwgcMh5NXwvJ9x0unVmAiEAppecVTSQ+yEPyBG415Og6sK+RC78pcByEC81
  C/QSwRYxggFpMIIBZQIBATAUMA8xDTALBgNVBAMMBGNlcnQCAQEwDQYJYIZIAWUD
  BAIBBQCggeQwGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0BCQUx
  DxcNMjUwNDAzMDAwMDAxWjAvBgkqhkiG9w0BCQQxIgQg7XACtDnprIRfIjV9gius
  FERzD722AW0+yUMil7nsn3MweQYJKoZIhvcNAQkPMWwwajALBglghkgBZQMEASow
  CwYJYIZIAWUDBAEWMAsGCWCGSAFlAwQBAjAKBggqhkiG9w0DBzAOBggqhkiG9w0D
  AgICAIAwDQYIKoZIhvcNAwICAUAwBwYFKw4DAgcwDQYIKoZIhvcNAwICASgwCgYI
  KoZIzj0EAwIESDBGAiEAssymc28HySAhg+XeWIpSbtzkwycr2JG6dzHRZ+vn0ocC
  IQCJVpo1FTLZOHSc9UpjS+VKR4cg50Iz0HiPyo6hwjCrwA==
  -----END PKCS7-----
PEM
cert = message.certificates.first
digest = OpenSSL::Digest.digest("SHA256", cert.tbs_bytes)
signature = OpenSSL::ASN1.decode(cert.to_der).value.last.value
p cert.public_key.dsa_verify_asn1(digest, signature)
store = OpenSSL::X509::Store.new
store.time = Time.utc(2025, 4, 3)
store.add_cert(cert)
p [message.verify([], store), message.data, message.error_string, message.type]
signer = message.signers.first
p [signer.issuer.to_s, signer.serial.to_i, signer.signed_time.to_i]
mail = OpenSSL::PKCS7.write_smime(message)
copy = OpenSSL::PKCS7.read_smime(mail)
p [copy.to_der == message.to_der, message.to_s == message.to_pem, message.to_text.include?("signed")]

bundle = OpenSSL::PKCS7.new
bundle.type = :signed
bundle.certificates = []
bundle.add_certificate(cert)
bundle.crls = []
bundle.add_data("")
bundle.detached = true
p [bundle.detached, bundle.detached?, bundle.certificates.first == cert, bundle.crls]
bundle.add_signer(signer)
p bundle.signers.first.serial == signer.serial
data = OpenSSL::PKCS7.new
data.type = :data
data.data = "garden"
p [OpenSSL::ASN1.decode(data.to_der).value.last.value.first.value, data.verify([], store)]
p data.error_string.nil?
data.error_string = nil
p data.error_string
