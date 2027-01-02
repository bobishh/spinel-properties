# targets: OpenSSL::BN#% OpenSSL::BN#* OpenSSL::BN#** OpenSSL::BN#+ OpenSSL::BN#+@ OpenSSL::BN#- OpenSSL::BN#-@ OpenSSL::BN#/ OpenSSL::BN#<=> OpenSSL::BN#== OpenSSL::BN#=== OpenSSL::BN#abs OpenSSL::BN#cmp OpenSSL::BN#coerce OpenSSL::BN#copy OpenSSL::BN#eql? OpenSSL::BN#gcd OpenSSL::BN#hash OpenSSL::BN#negative? OpenSSL::BN#num_bits OpenSSL::BN#num_bytes OpenSSL::BN#odd? OpenSSL::BN#one? OpenSSL::BN#pretty_print OpenSSL::BN#prime? OpenSSL::BN#prime_fasttest? OpenSSL::BN#sqr OpenSSL::BN#to_bn OpenSSL::BN#to_i OpenSSL::BN#to_int OpenSSL::BN#to_s OpenSSL::BN#ucmp OpenSSL::BN#zero?
require "openssl"

require "pp"

x = 42.to_bn
y = 5.to_bn
p [(x + y).to_i, (x - y).to_int, (x * y).to_s(16), (x / y).map(&:to_i), (x % y).to_i]
p [(y ** 3).to_i, y.sqr.to_i, x.gcd(30).to_i, x.coerce(7)]
p [(+x).to_i, (-x).negative?, (-x).abs == x, x.to_bn.equal?(x)]
p [x <=> y, x.cmp(-x), x.ucmp(-x), x === y, x.num_bits, x.num_bytes]
p [x.odd?, (y - y).zero?, (x % y).one?, y.prime?, x.prime_fasttest?]
copy = 0.to_bn
copy.copy(x)
p [copy.eql?(x), copy.hash == x.hash, copy.equal?(x)]
printer = PP.new(+"")
copy.pretty_print(printer)
printer.flush
p printer.output
