# targets: OpenSSL::HMAC#<< OpenSSL::HMAC#== OpenSSL::HMAC#base64digest OpenSSL::HMAC#digest OpenSSL::HMAC#hexdigest OpenSSL::HMAC#inspect OpenSSL::HMAC#reset OpenSSL::HMAC#to_s OpenSSL::HMAC#update OpenSSL::HMAC.base64digest OpenSSL::HMAC.digest OpenSSL::HMAC.hexdigest
require "openssl"

# RFC 4231 section 4.2, public test case 1.
key = "\x0b".b * 20
text = "Hi There"
expected = "896fb1128abbdf196832107cd49df33f47b4b1169912ba4f53684b22"
mac = OpenSSL::HMAC.new(key, "SHA224")
mac.update("Hi ")
mac << "There"
p [mac.hexdigest == expected, mac.digest == OpenSSL::HMAC.digest("SHA224", key, text)]
p [mac.to_s == OpenSSL::HMAC.hexdigest("SHA224", key, text), mac.inspect == expected]
p [mac.base64digest, mac.base64digest == OpenSSL::HMAC.base64digest("SHA224", key, text)]
copy = mac.dup
mac.reset
p [mac == copy, mac.update(text) == copy]
