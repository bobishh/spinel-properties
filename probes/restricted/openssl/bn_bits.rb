# targets: OpenSSL::BN#<< OpenSSL::BN#>> OpenSSL::BN#bit_set? OpenSSL::BN#clear_bit! OpenSSL::BN#get_flags OpenSSL::BN#lshift! OpenSSL::BN#mask_bits! OpenSSL::BN#rshift! OpenSSL::BN#set_bit! OpenSSL::BN#set_flags
require "openssl"

value = 13.to_bn
p [(value << 3).to_i, (value >> 1).to_i, value.to_i]
value.set_bit!(5)
value.clear_bit!(2)
p [value.bit_set?(5), value.bit_set?(2), value.to_i]
value.mask_bits!(4)
p [value.lshift!(2).equal?(value), value.to_i, value.rshift!(1).to_i]
flag = OpenSSL::BN::CONSTTIME
value.set_flags(flag)
p value.get_flags(flag) == flag
