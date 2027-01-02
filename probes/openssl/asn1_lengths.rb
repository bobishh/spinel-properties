# targets: OpenSSL::ASN1.EndOfContent OpenSSL::ASN1::EndOfContent#to_der OpenSSL::ASN1::ASN1Data#indefinite_length OpenSSL::ASN1::ASN1Data#indefinite_length= OpenSSL::ASN1::ASN1Data#infinite_length OpenSSL::ASN1::ASN1Data#infinite_length=
require "openssl"

row = OpenSSL::ASN1.Sequence([OpenSSL::ASN1.Integer(7)])
initial = row.to_der
row.indefinite_length = true
p [row.infinite_length, row.to_der.bytes, OpenSSL::ASN1.EndOfContent.to_der.bytes]
row.infinite_length = false
p [row.indefinite_length, row.to_der.bytes, row.to_der == initial]
