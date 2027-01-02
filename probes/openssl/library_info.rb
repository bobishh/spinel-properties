# targets: OpenSSL.debug OpenSSL.errors
require "openssl"

p [require("openssl"), OpenSSL::VERSION, OpenSSL::OPENSSL_VERSION_NUMBER > 0]
p [OpenSSL.debug, OpenSSL.errors]
