# targets: OpenSSL::ASN1.BMPString OpenSSL::ASN1.GeneralString OpenSSL::ASN1.GraphicString OpenSSL::ASN1.IA5String OpenSSL::ASN1.ISO64String OpenSSL::ASN1.NumericString OpenSSL::ASN1.PrintableString OpenSSL::ASN1.T61String OpenSSL::ASN1.UniversalString OpenSSL::ASN1.VideotexString OpenSSL::ASN1.decode_all
require "openssl"

a = OpenSSL::ASN1
items = [
  a.BMPString("\0K".b), a.GeneralString("Blue"), a.GraphicString("Sky"),
  a.IA5String("Kite"), a.ISO64String("Wind"), a.NumericString("12 34"),
  a.PrintableString("A-B"), a.T61String("Red"), a.UniversalString("\0\0\0K".b),
  a.VideotexString("Sea")
]
encoded = items.map { |item| item.to_der }.join
copies = a.decode_all(encoded)
p copies.size
copies.each_with_index do |item, index|
  p [item.class, item.tag, item.value.bytes, item.to_der == items[index].to_der]
end
