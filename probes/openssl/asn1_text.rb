# targets: OpenSSL::ASN1.UTF8String OpenSSL::ASN1.OctetString OpenSSL::ASN1::Primitive#to_der OpenSSL::ASN1::ASN1Data#to_der
require "openssl"

title = OpenSSL::ASN1.UTF8String("Café")
payload = OpenSSL::ASN1.OctetString("A\0B".b)
box = OpenSSL::ASN1::ASN1Data.new([title, payload], 2, :CONTEXT_SPECIFIC)
p [title.value, title.to_der.bytes, payload.to_der.bytes, box.to_der.bytes]
