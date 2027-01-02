# targets: OpenSSL::X509::CRL#add_extension OpenSSL::X509::CRL#add_revoked OpenSSL::X509::CRL#extensions OpenSSL::X509::CRL#extensions= OpenSSL::X509::CRL#issuer OpenSSL::X509::CRL#issuer= OpenSSL::X509::CRL#last_update OpenSSL::X509::CRL#last_update= OpenSSL::X509::CRL#next_update OpenSSL::X509::CRL#next_update= OpenSSL::X509::CRL#revoked OpenSSL::X509::CRL#revoked= OpenSSL::X509::CRL#version OpenSSL::X509::CRL#version= OpenSSL::X509::CRL#to_text OpenSSL::X509::Revoked#== OpenSSL::X509::Revoked#add_extension OpenSSL::X509::Revoked#extensions OpenSSL::X509::Revoked#extensions= OpenSSL::X509::Revoked#serial OpenSSL::X509::Revoked#serial= OpenSSL::X509::Revoked#time OpenSSL::X509::Revoked#time= OpenSSL::X509::Revoked#to_der
require "openssl"

x509 = OpenSSL::X509
now = Time.utc(2020, 1, 1)
entry = x509::Revoked.new
entry.serial = 23
entry.time = now
reason = x509::Extension.new("CRLReason", OpenSSL::ASN1.Enumerated(4))
entry.extensions = []
entry.add_extension(reason)
p [entry.serial.to_i, entry.time.to_i, entry.extensions.map(&:to_a), entry.to_der.bytes]

list = x509::CRL.new
list.issuer = x509::Name.parse("/CN=Garden")
list.version = 1
list.last_update = now
list.next_update = now + 86400
list.extensions = []
list.add_extension(x509::Extension.new("crlNumber", OpenSSL::ASN1.Integer(3)))
list.revoked = []
list.add_revoked(entry)
p [list.issuer.to_s, list.version, list.last_update.to_i, list.next_update.to_i]
p [list.revoked.first == entry, list.extensions.map(&:to_a), list.to_text.include?("Garden")]
