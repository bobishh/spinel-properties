# targets: Random::Formatter#rand
require "securerandom"
p [:bounded, SecureRandom.rand(1), SecureRandom.rand(4..4), SecureRandom.rand(9).between?(0, 8)]
