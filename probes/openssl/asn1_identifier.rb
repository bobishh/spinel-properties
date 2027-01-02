# targets: OpenSSL::ASN1.ObjectId OpenSSL::ASN1::ObjectId#oid OpenSSL::ASN1::ObjectId#sn OpenSSL::ASN1::ObjectId#ln
require "openssl"

["CN", "2.5.4.3", "organizationName"].each do |field|
  name = OpenSSL::ASN1.ObjectId(field)
  p [field, name.oid, name.sn, name.ln, name.to_der.bytes]
end
