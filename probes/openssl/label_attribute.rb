# targets: OpenSSL::X509::Attribute#oid OpenSSL::X509::Attribute#oid= OpenSSL::X509::Attribute#value OpenSSL::X509::Attribute#value= OpenSSL::X509::Attribute#to_der OpenSSL::X509::Attribute#==
require "openssl"

field = OpenSSL::X509::Attribute.new("O", OpenSSL::ASN1.Set([OpenSSL::ASN1.UTF8String("Gallery")]))
copy = OpenSSL::X509::Attribute.new(field.to_der)
p [field.oid, field.value.value.first.value, copy == field]
field.oid = "CN"
field.value = OpenSSL::ASN1.Set([OpenSSL::ASN1.UTF8String("Blue")])
p [field.oid, field.value.value.first.value, field.to_der.bytes, copy == field]
