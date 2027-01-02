# targets: OpenSSL::Cipher#padding= OpenSSL::Cipher#pkcs5_keyivgen OpenSSL::Cipher#random_iv OpenSSL::Cipher#random_key OpenSSL::KDF.hkdf OpenSSL::KDF.pbkdf2_hmac OpenSSL::KDF.scrypt OpenSSL::PKCS5.pbkdf2_hmac OpenSSL::PKCS5.pbkdf2_hmac_sha1
require "openssl"
cipher = OpenSSL::Cipher.new("aes-256-cbc")
cipher.encrypt
cipher.padding = 1
p [cipher.random_key.bytesize == cipher.key_len, cipher.random_iv.bytesize == cipher.iv_len]
cipher.pkcs5_keyivgen("sample", "12345678", 10000, "SHA256")
p (cipher.update("sample") + cipher.final).bytesize
p OpenSSL::KDF.hkdf("sample", salt: "example", info: "test", length: 32, hash: "SHA256").bytesize
p OpenSSL::KDF.scrypt("sample", salt: "example", N: 16384, r: 8, p: 1, length: 32).bytesize
p OpenSSL::KDF.pbkdf2_hmac("sample", salt: "example", iterations: 10000, length: 32, hash: "SHA256").bytesize
p OpenSSL::PKCS5.pbkdf2_hmac("sample", "example", 10000, 32, "SHA256").bytesize
p OpenSSL::PKCS5.pbkdf2_hmac_sha1("sample", "example", 10000, 32).bytesize
