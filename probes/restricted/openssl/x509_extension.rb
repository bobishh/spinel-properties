# targets: OpenSSL::X509::Extension#== OpenSSL::X509::Extension#critical= OpenSSL::X509::Extension#critical? OpenSSL::X509::Extension#oid OpenSSL::X509::Extension#oid= OpenSSL::X509::Extension#to_a OpenSSL::X509::Extension#to_der OpenSSL::X509::Extension#to_h OpenSSL::X509::Extension#to_s OpenSSL::X509::Extension#value OpenSSL::X509::Extension#value= OpenSSL::X509::Extension#value_der OpenSSL::X509::ExtensionFactory#create_ext OpenSSL::X509::ExtensionFactory#create_ext_from_array OpenSSL::X509::ExtensionFactory#create_ext_from_hash OpenSSL::X509::ExtensionFactory#create_ext_from_string OpenSSL::X509::ExtensionFactory#create_extension
require "openssl"

factory = OpenSSL::X509::ExtensionFactory.new
usage = factory.create_ext("keyUsage", "digitalSignature", true)
p [usage.oid, usage.critical?, usage.value, usage.value_der.bytes]
p [usage.to_a, usage.to_h, usage.to_s]
p [factory.create_ext_from_array(usage.to_a) == usage,
   factory.create_ext_from_hash(usage.to_h) == usage,
   factory.create_ext_from_string(usage.to_s) == usage]
copy = OpenSSL::X509::Extension.new(usage.to_der)
alt = factory.create_extension(["subjectAltName", "DNS:maple.example"])
copy.oid = alt.oid
copy.value = alt.value_der
copy.critical = false
p [copy == alt, copy.to_a, usage.to_a]
