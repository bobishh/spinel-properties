# targets: OpenSSL::BN#mod_add OpenSSL::BN#mod_sub OpenSSL::BN#mod_mul OpenSSL::BN#mod_exp OpenSSL::BN#mod_inverse OpenSSL::BN#mod_sqr OpenSSL::BN#mod_sqrt
require "openssl"

x = 9.to_bn
y = 5.to_bn
m = 11.to_bn
p [x.mod_add(y, m).to_i, x.mod_sub(y, m).to_i, x.mod_mul(y, m).to_i]
p [x.mod_exp(y, m).to_i, x.mod_inverse(m).to_i, y.mod_sqr(m).to_i]
root = x.mod_sqrt(m)
p root.mod_sqr(m) == x
