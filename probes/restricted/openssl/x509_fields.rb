# targets: OpenSSL::X509::Certificate#issuer OpenSSL::X509::Certificate#issuer= OpenSSL::X509::Certificate#not_after OpenSSL::X509::Certificate#not_after= OpenSSL::X509::Certificate#not_before OpenSSL::X509::Certificate#not_before= OpenSSL::X509::Certificate#serial OpenSSL::X509::Certificate#serial= OpenSSL::X509::Certificate#subject OpenSSL::X509::Certificate#subject= OpenSSL::X509::Certificate#version OpenSSL::X509::Certificate#version= OpenSSL::X509::Certificate#inspect OpenSSL::X509::Certificate#pretty_print OpenSSL::X509::ExtensionFactory#config OpenSSL::X509::ExtensionFactory#config= OpenSSL::X509::ExtensionFactory#issuer_certificate OpenSSL::X509::ExtensionFactory#issuer_certificate= OpenSSL::X509::ExtensionFactory#subject_certificate OpenSSL::X509::ExtensionFactory#subject_certificate= OpenSSL::X509::ExtensionFactory#subject_request OpenSSL::X509::ExtensionFactory#subject_request= OpenSSL::X509::ExtensionFactory#crl OpenSSL::X509::ExtensionFactory#crl=
require "openssl"

require "pp"

cert = OpenSSL::X509::Certificate.new
cert.subject = OpenSSL::X509::Name.parse("/CN=Maple")
cert.issuer = OpenSSL::X509::Name.parse("/CN=Garden")
cert.version = 2
cert.serial = 17
cert.not_before = Time.utc(2023, 1, 1)
cert.not_after = Time.utc(2024, 1, 1)
p [cert.subject.to_s, cert.issuer.to_s, cert.version, cert.serial.to_i]
p [cert.not_before.to_i, cert.not_after.to_i, cert.inspect.include?("Maple")]
printer = PP.new(+"")
cert.pretty_print(printer)
printer.flush
p printer.output.include?("Garden")

factory = OpenSSL::X509::ExtensionFactory.new
factory.subject_certificate = cert
factory.issuer_certificate = OpenSSL::X509::Certificate.new
factory.subject_request = OpenSSL::X509::Request.new
factory.crl = OpenSSL::X509::CRL.new
factory.config = OpenSSL::Config.parse("[names]\nDNS.1=maple.example\n")
p [factory.issuer_certificate.class, factory.subject_certificate.equal?(cert),
   factory.subject_request.class, factory.crl.class, factory.config["names"]]
p factory.create_ext("subjectAltName", "@names").value
