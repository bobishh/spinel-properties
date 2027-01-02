# targets: Integer#to_bn
require "openssl"
[-1, 0, 1, 65537].each do |n|
  value = n.to_bn
  p [:convert, n, value.class, value.to_i, value.to_s(16)]
end
