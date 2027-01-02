# targets: OpenSSL::Digest::MD4.digest OpenSSL::Digest::MD4.hexdigest OpenSSL::Digest::MD5.digest OpenSSL::Digest::MD5.hexdigest OpenSSL::Digest::RIPEMD160.digest OpenSSL::Digest::RIPEMD160.hexdigest OpenSSL::Digest::SHA1.digest OpenSSL::Digest::SHA1.hexdigest OpenSSL::Digest::SHA224.digest OpenSSL::Digest::SHA224.hexdigest OpenSSL::Digest::SHA256.digest OpenSSL::Digest::SHA256.hexdigest OpenSSL::Digest::SHA384.digest OpenSSL::Digest::SHA384.hexdigest OpenSSL::Digest::SHA512.digest OpenSSL::Digest::SHA512.hexdigest
require "openssl"

def digest_format
  yield
rescue OpenSSL::Digest::DigestError => error
  error.class
end

text = "maple"
p [:MD4, digest_format { OpenSSL::Digest::MD4.digest(text).unpack1("H*") },
   digest_format { OpenSSL::Digest::MD4.hexdigest(text) }]
p [:MD5, digest_format { OpenSSL::Digest::MD5.digest(text).unpack1("H*") },
   digest_format { OpenSSL::Digest::MD5.hexdigest(text) }]
p [:RIPEMD160, digest_format { OpenSSL::Digest::RIPEMD160.digest(text).unpack1("H*") },
   digest_format { OpenSSL::Digest::RIPEMD160.hexdigest(text) }]
p [:SHA1, digest_format { OpenSSL::Digest::SHA1.digest(text).unpack1("H*") },
   digest_format { OpenSSL::Digest::SHA1.hexdigest(text) }]
p [:SHA224, digest_format { OpenSSL::Digest::SHA224.digest(text).unpack1("H*") },
   digest_format { OpenSSL::Digest::SHA224.hexdigest(text) }]
p [:SHA256, digest_format { OpenSSL::Digest::SHA256.digest(text).unpack1("H*") },
   digest_format { OpenSSL::Digest::SHA256.hexdigest(text) }]
p [:SHA384, digest_format { OpenSSL::Digest::SHA384.digest(text).unpack1("H*") },
   digest_format { OpenSSL::Digest::SHA384.hexdigest(text) }]
p [:SHA512, digest_format { OpenSSL::Digest::SHA512.digest(text).unpack1("H*") },
   digest_format { OpenSSL::Digest::SHA512.hexdigest(text) }]
