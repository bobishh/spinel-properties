# targets: OpenSSL::ASN1::ObjectId#long_name OpenSSL::ASN1::ObjectId#short_name OpenSSL::ASN1::ObjectId#==
require "openssl"

name = OpenSSL::ASN1.ObjectId("CN")
p [name.short_name, name.long_name]
p [name == OpenSSL::ASN1.ObjectId("2.5.4.3"), name == OpenSSL::ASN1.ObjectId("O")]
