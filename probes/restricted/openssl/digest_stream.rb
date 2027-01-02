# targets: OpenSSL.Digest OpenSSL.fixed_length_secure_compare OpenSSL.secure_compare OpenSSL.fips_mode OpenSSL::Digest#<< OpenSSL::Digest#block_length OpenSSL::Digest#digest_length OpenSSL::Digest#name OpenSSL::Digest#reset OpenSSL::Digest#update OpenSSL::Digest.digest OpenSSL::Digest.digests OpenSSL::Random.status? OpenSSL::Provider.provider_names
require "openssl"

digest = OpenSSL.Digest("SHA256").new
p [digest.name, digest.digest_length, digest.block_length]
p [OpenSSL::Digest.digests.map(&:upcase).include?("SHA256"), OpenSSL.fips_mode, OpenSSL::Random.status?]
p OpenSSL::Provider.provider_names.include?("default")
digest.update("map")
digest << "le"
expected = OpenSSL::Digest.digest("SHA256", "maple")
p [OpenSSL.fixed_length_secure_compare(digest.digest, expected), OpenSSL.secure_compare("oak", "maple")]
digest.reset
p [digest.hexdigest, OpenSSL.fixed_length_secure_compare("oak", "elm")]
