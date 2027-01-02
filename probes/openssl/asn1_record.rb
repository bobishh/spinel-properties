# targets: OpenSSL::ASN1.Integer OpenSSL::ASN1.BitString OpenSSL::ASN1.Sequence OpenSSL::ASN1.decode OpenSSL::ASN1.traverse OpenSSL::ASN1::BitString#unused_bits OpenSSL::ASN1::BitString#unused_bits= OpenSSL::ASN1::ASN1Data#value OpenSSL::ASN1::ASN1Data#tag OpenSSL::ASN1::ASN1Data#tag_class OpenSSL::ASN1::Constructive#each OpenSSL::ASN1::Constructive#to_der
require "openssl"

flags = OpenSSL::ASN1.BitString("\xa0".b)
flags.unused_bits = 5
record = OpenSSL::ASN1.Sequence([OpenSSL::ASN1.Integer(-7), flags])
bytes = record.to_der
p [bytes.bytes, record.tag == OpenSSL::ASN1::SEQUENCE, record.tag_class]
OpenSSL::ASN1.traverse(bytes) { |header| p header }
copy = OpenSSL::ASN1.decode(bytes)
tags = []
copy.each { |node| tags << node.tag }
count, bits = copy.value
p [tags, count.value.to_i, bits.value.bytes, bits.unused_bits, copy.to_der == bytes]
