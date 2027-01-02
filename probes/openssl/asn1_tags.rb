# targets: OpenSSL::ASN1::ASN1Data#tag= OpenSSL::ASN1::ASN1Data#tag_class= OpenSSL::ASN1::ASN1Data#value= OpenSSL::ASN1::Constructive#tagging OpenSSL::ASN1::Constructive#tagging= OpenSSL::ASN1::Primitive#tagging OpenSSL::ASN1::Primitive#tagging=
require "openssl"

item = OpenSSL::ASN1.Integer(1, 3, :EXPLICIT)
group = OpenSSL::ASN1.Sequence([item], 4, :EXPLICIT)
p [item.tagging, group.tagging, group.to_der.bytes]
item.value = 42
item.tag = 2
item.tag_class = :APPLICATION
item.tagging = :IMPLICIT
group.tagging = :IMPLICIT
p [item.value, item.tag, item.tag_class, item.tagging, group.tagging, group.to_der.bytes]
