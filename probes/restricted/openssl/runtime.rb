# targets: OpenSSL.debug= OpenSSL.fips_mode= OpenSSL::ASN1::ObjectId.register OpenSSL::BN.generate_prime OpenSSL::Provider#inspect OpenSSL::Provider#name OpenSSL::Provider#unload OpenSSL::Provider.load OpenSSL::Random.load_random_file OpenSSL::Random.random_add OpenSSL::Random.seed OpenSSL::Random.write_random_file
require "openssl"
OpenSSL.debug = OpenSSL.debug
OpenSSL.fips_mode = OpenSSL.fips_mode
p [OpenSSL.debug, OpenSSL.fips_mode]
OpenSSL::ASN1::ObjectId.register("1.3.6.1.4.1.32473.12", "GardenRoot", "Garden Root")
p OpenSSL::ASN1::ObjectId.new("GardenRoot").oid
p OpenSSL::BN.generate_prime(256, false).num_bits
provider = OpenSSL::Provider.load("default")
p [provider.name, provider.inspect.include?("default")]
provider.unload
OpenSSL::Random.seed(OpenSSL::Random.random_bytes(32))
OpenSSL::Random.random_add("test input", 0)
p OpenSSL::Random.status?
begin
  File.umask(0o077)
  OpenSSL::Random.write_random_file("random.bin")
  p File.size("random.bin").positive?
  OpenSSL::Random.load_random_file("random.bin")
  p OpenSSL::Random.status?
ensure
  File.unlink("random.bin") if File.exist?("random.bin")
end
