# targets: OpenSSL::PKey::EC.builtin_curves OpenSSL::PKey::EC#check_key OpenSSL::PKey::EC#export OpenSSL::PKey::EC#group OpenSSL::PKey::EC#private? OpenSSL::PKey::EC#private_key OpenSSL::PKey::EC#private_key? OpenSSL::PKey::EC#public? OpenSSL::PKey::EC#public_key OpenSSL::PKey::EC#public_key? OpenSSL::PKey::EC#to_der OpenSSL::PKey::EC#to_pem OpenSSL::PKey::EC::Group#== OpenSSL::PKey::EC::Group#asn1_flag OpenSSL::PKey::EC::Group#asn1_flag= OpenSSL::PKey::EC::Group#cofactor OpenSSL::PKey::EC::Group#curve_name OpenSSL::PKey::EC::Group#degree OpenSSL::PKey::EC::Group#eql? OpenSSL::PKey::EC::Group#generator OpenSSL::PKey::EC::Group#order OpenSSL::PKey::EC::Group#point_conversion_form OpenSSL::PKey::EC::Group#point_conversion_form= OpenSSL::PKey::EC::Group#seed OpenSSL::PKey::EC::Group#to_der OpenSSL::PKey::EC::Group#to_pem OpenSSL::PKey::EC::Group#to_text OpenSSL::PKey::EC::Point#== OpenSSL::PKey::EC::Point#eql? OpenSSL::PKey::EC::Point#group OpenSSL::PKey::EC::Point#infinity? OpenSSL::PKey::EC::Point#on_curve? OpenSSL::PKey::EC::Point#to_bn OpenSSL::PKey::EC::Point#to_octet_string
require "openssl"

# SPKI from Ruby's test/openssl/test_pkey_ec.rb.
pem = <<~PEM
  -----BEGIN PUBLIC KEY-----
  MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEFglk2c+oVUIKQ64eZG9bhLNPWB7l
  SZ/ArK41eGy5wAzU/0G51XttCeBUl+MahZtn9fO1JKdF4qJmS39dXnpENg==
  -----END PUBLIC KEY-----
PEM
key = OpenSSL::PKey.read(pem)
p [key.public?, key.public_key?, key.private?, key.private_key?, key.private_key.nil?, key.check_key]
p [key.to_pem == pem, key.export == pem, key.to_der == key.public_to_der]
group = key.group
p [group.curve_name, group.degree, group.order.num_bits, group.cofactor.to_i, group.seed.bytesize]
p OpenSSL::PKey::EC.builtin_curves.map(&:first).include?(group.curve_name)
copy = OpenSSL::PKey::EC::Group.new(group.to_pem)
copy.asn1_flag = OpenSSL::PKey::EC::NAMED_CURVE
p [copy == group, copy.eql?(group), copy.asn1_flag, copy.to_der == group.to_der,
   copy.to_text.include?(group.curve_name)]
copy.point_conversion_form = :compressed
point = key.public_key
p [point.group == group, point.infinity?, point.on_curve?, point == group.generator]
form = copy.point_conversion_form
octets = point.to_octet_string(form)
p [form, octets.bytesize, point.to_bn(form).to_s(2) == octets]
p point.eql?(OpenSSL::PKey::EC::Point.new(copy, octets))
