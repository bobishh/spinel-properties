# targets: OpenSSL::X509::Request#add_attribute OpenSSL::X509::Request#attributes OpenSSL::X509::Request#attributes= OpenSSL::X509::Request#public_key OpenSSL::X509::Request#public_key= OpenSSL::X509::Request#subject OpenSSL::X509::Request#subject= OpenSSL::X509::Request#to_text OpenSSL::X509::Request#version OpenSSL::X509::Request#version=
require "openssl"

# SPKI from Ruby's test/openssl/test_pkey_ec.rb.
pem = <<~PEM
  -----BEGIN PUBLIC KEY-----
  MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEFglk2c+oVUIKQ64eZG9bhLNPWB7l
  SZ/ArK41eGy5wAzU/0G51XttCeBUl+MahZtn9fO1JKdF4qJmS39dXnpENg==
  -----END PUBLIC KEY-----
PEM
key = OpenSSL::PKey.read(pem)
request = OpenSSL::X509::Request.new
request.version = 0
request.subject = OpenSSL::X509::Name.parse("/CN=Maple")
request.public_key = key
request.attributes = []
department = OpenSSL::ASN1.Set([OpenSSL::ASN1.UTF8String("Garden")])
request.add_attribute(OpenSSL::X509::Attribute.new("OU", department))
p [request.version, request.subject.to_s, request.public_key.compare?(key)]
p [request.attributes.map(&:oid), request.to_text.include?("Maple")]
