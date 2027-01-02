# targets: OpenSSL::PKey::EC::Group#seed= OpenSSL::PKey::EC::Group#set_generator OpenSSL::PKey::EC::Point#add OpenSSL::PKey::EC::Point#mul OpenSSL::PKey::EC::Point#make_affine! OpenSSL::PKey::EC::Point#invert! OpenSSL::PKey::EC::Point#set_to_infinity!
require "openssl"

group = OpenSSL::PKey::EC::Group.new("prime256v1")
copy = OpenSSL::PKey::EC::Group.new(group.to_der)
copy.seed = group.seed
copy.set_generator(group.generator, group.order, group.cofactor)
p [copy == group, copy.seed == group.seed]
point = copy.generator
p [point.add(point) == point.mul(2), point.on_curve?]
point.make_affine!
p point == group.generator
point.invert!
p point.add(group.generator).infinity?
point.set_to_infinity!
p point.infinity?
