# targets: OpenSSL::Cipher#auth_data= OpenSSL::Cipher#auth_tag OpenSSL::Cipher#auth_tag= OpenSSL::Cipher#auth_tag_len= OpenSSL::Cipher#ccm_data_len= OpenSSL::Cipher#final OpenSSL::Cipher#iv= OpenSSL::Cipher#key= OpenSSL::Cipher#update
require "openssl"

# RFC 3610 section 8, public packet vector 1.
key = ["c0c1c2c3c4c5c6c7c8c9cacbcccdcecf"].pack("H*")
nonce = ["00000003020100a0a1a2a3a4a5"].pack("H*")
header = (0..7).to_a.pack("C*")
content = (8..30).to_a.pack("C*")
expected = ["588c979a61c663d2f066d0c2c0f989806d5f6b61dac384"].pack("H*")
tag = ["17e8d12cfdf926e0"].pack("H*")

writer = OpenSSL::Cipher.new("aes-128-ccm").encrypt
writer.auth_tag_len = tag.bytesize
writer.iv_len = nonce.bytesize
writer.key = key
writer.iv = nonce
writer.ccm_data_len = content.bytesize
writer.auth_data = header
p [writer.update(content) + writer.final == expected, writer.auth_tag == tag]

reader = OpenSSL::Cipher.new("aes-128-ccm").decrypt
reader.auth_tag_len = tag.bytesize
reader.iv_len = nonce.bytesize
reader.key = key
reader.iv = nonce
reader.ccm_data_len = expected.bytesize
reader.auth_tag = tag
reader.auth_data = header
p reader.update(expected) + reader.final == content
