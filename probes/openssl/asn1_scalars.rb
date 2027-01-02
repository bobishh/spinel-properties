# targets: OpenSSL::ASN1.Boolean OpenSSL::ASN1.Enumerated OpenSSL::ASN1.Null OpenSSL::ASN1.Set OpenSSL::ASN1.GeneralizedTime OpenSSL::ASN1.UTCTime
require "openssl"

a = OpenSSL::ASN1
fields = a.Set([a.Boolean(false), a.Enumerated(3), a.Null(nil)])
p [fields.tag, fields.to_der.bytes]
instant = Time.utc(2024, 2, 29, 14, 15, 16)
[a.UTCTime(instant), a.GeneralizedTime(instant)].each do |stamp|
  p [stamp.tag, stamp.to_der.bytes, a.decode(stamp.to_der).value == instant]
end
