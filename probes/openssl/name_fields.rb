# targets: OpenSSL::X509::Name.parse OpenSSL::X509::Name.parse_openssl OpenSSL::X509::Name#add_entry OpenSSL::X509::Name#cmp OpenSSL::X509::Name#<=> OpenSSL::X509::Name#eql? OpenSSL::X509::Name#to_a OpenSSL::X509::Name#to_s OpenSSL::X509::Name#to_der
require "openssl"

name = OpenSSL::X509::Name.parse("/C=CA/O=Library")
same = OpenSSL::X509::Name.parse_openssl("C=CA, O=Library")
p [name.to_a, name.to_s, name.cmp(same), name <=> same, name.eql?(same)]
name.add_entry("CN", "Catalog")
copy = OpenSSL::X509::Name.new(name.to_der)
p [copy.to_a, copy.to_s, copy.eql?(name), copy.eql?(same), copy <=> "Catalog"]
