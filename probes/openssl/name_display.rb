# targets: OpenSSL::X509::Name.parse_rfc2253 OpenSSL::X509::Name#to_utf8 OpenSSL::X509::Name#inspect OpenSSL::X509::Name#pretty_print OpenSSL::X509::Name::RFC2253DN.scan OpenSSL::X509::Name::RFC2253DN.expand_hexstring OpenSSL::X509::Name::RFC2253DN.expand_pair OpenSSL::X509::Name::RFC2253DN.expand_value
require "openssl"
require "pp"

parser = OpenSSL::X509::Name::RFC2253DN
text = 'CN=Blue\, Green,O=Gallery,C=CA'
p parser.scan(text)
p parser.expand_pair('Blue\2C Green')
p parser.expand_hexstring("0C03526564")
p parser.expand_value(nil, nil, 'Blue\, Green')
name = OpenSSL::X509::Name.parse_rfc2253(text)
p [name.to_utf8, name.inspect]
buffer = +""
printer = PP.new(buffer)
name.pretty_print(printer)
printer.flush
p buffer
