# targets: OpenSSL::Cipher.ciphers OpenSSL::Cipher#name OpenSSL::Cipher#authenticated? OpenSSL::Cipher#block_size OpenSSL::Cipher#iv_len OpenSSL::Cipher#iv_len= OpenSSL::Cipher#key_len OpenSSL::Cipher#key_len= OpenSSL::Cipher#encrypt OpenSSL::Cipher#decrypt OpenSSL::Cipher#reset
require "openssl"

cipher = OpenSSL::Cipher.new("aes-256-gcm")
p OpenSSL::Cipher.ciphers.map(&:downcase).include?("aes-256-gcm")
p [cipher.name, cipher.authenticated?, cipher.block_size, cipher.iv_len, cipher.key_len]
cipher.encrypt
cipher.iv_len = 16
cipher.key_len = 32
p [cipher.iv_len, cipher.key_len, cipher.reset.equal?(cipher)]
cipher.decrypt
p [cipher.name, cipher.iv_len, cipher.key_len]
