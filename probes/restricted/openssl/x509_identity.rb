# targets: OpenSSL::X509::Extension::Helpers#find_extension OpenSSL::X509::Extension::AuthorityInfoAccess#ca_issuer_uris OpenSSL::X509::Extension::AuthorityInfoAccess#ocsp_uris OpenSSL::X509::Extension::CRLDistributionPoints#crl_uris OpenSSL::X509::Extension::SubjectKeyIdentifier#subject_key_identifier OpenSSL::X509::Extension::AuthorityKeyIdentifier#authority_key_identifier OpenSSL::X509::Certificate#extensions OpenSSL::X509::Certificate#extensions= OpenSSL::X509::Certificate#add_extension OpenSSL::SSL.verify_certificate_identity OpenSSL::SSL.verify_hostname OpenSSL::SSL.verify_wildcard
require "openssl"

cert = OpenSSL::X509::Certificate.new
factory = OpenSSL::X509::ExtensionFactory.new
p [cert.crl_uris, cert.ocsp_uris, cert.subject_key_identifier]
cert.extensions = [
  factory.create_ext("authorityInfoAccess", "caIssuers;URI:https://ca.example/cert,OCSP;URI:https://ca.example/status"),
  factory.create_ext("crlDistributionPoints", "URI:https://ca.example/list"),
  factory.create_ext("subjectAltName", "DNS:maple.example"),
  factory.create_ext("subjectKeyIdentifier", "01:02:03:04")
]
factory.issuer_certificate = cert
cert.add_extension(factory.create_ext("authorityKeyIdentifier", "keyid:always"))
p [cert.extensions.size, cert.find_extension("subjectAltName").value]
p [cert.crl_uris, cert.ca_issuer_uris, cert.ocsp_uris]
p [cert.subject_key_identifier.bytes, cert.authority_key_identifier.bytes]
p [OpenSSL::SSL.verify_certificate_identity(cert, "maple.example"),
   OpenSSL::SSL.verify_certificate_identity(cert, "elm.example")]
p [OpenSSL::SSL.verify_hostname("maple.example", "*.example"),
   OpenSSL::SSL.verify_wildcard("maple", "*"), OpenSSL::SSL.verify_wildcard("elm", "maple")]
