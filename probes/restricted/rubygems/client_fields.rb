# targets: Gem::ConfigFile#ssl_ca_cert= Gem::Net::HTTP#ca_file= Gem::Net::HTTP#ca_path= Gem::Net::HTTP#cert= Gem::Net::HTTP#cert_store= Gem::Net::HTTP#ciphers= Gem::Net::HTTP#extra_chain_cert= Gem::Net::HTTP#key= Gem::Net::HTTP#max_version= Gem::Net::HTTP#min_version= Gem::Net::HTTP#ssl_version= Gem::Net::HTTP#verify_callback= Gem::Net::HTTP#verify_mode= Gem::Net::HTTP::Persistent#ca_file= Gem::Net::HTTP::Persistent#ca_path= Gem::Net::HTTP::Persistent#cert= Gem::Net::HTTP::Persistent#cert_store= Gem::Net::HTTP::Persistent#certificate= Gem::Net::HTTP::Persistent#ciphers= Gem::Net::HTTP::Persistent#extra_chain_cert= Gem::Net::HTTP::Persistent#key= Gem::Net::HTTP::Persistent#max_version= Gem::Net::HTTP::Persistent#min_version= Gem::Net::HTTP::Persistent#private_key= Gem::Net::HTTP::Persistent#ssl_version= Gem::Net::HTTP::Persistent#verify_callback= Gem::Net::HTTP::Persistent#verify_mode= Gem::Net::HTTP::Persistent#ssl Gem::Net::Protocol.protocol_param
require "rubygems"
require "bundler/vendored_persistent"
config = Gem::ConfigFile.new([])
config.ssl_ca_cert = nil
p config.ssl_ca_cert
client = Gem::Net::HTTP.new("example.invalid", 80, nil)
client.ca_file = "fixture.pem"
client.ca_path = "sample"
client.cert = nil
client.cert_store = nil
client.ciphers = nil
client.extra_chain_cert = []
client.key = nil
client.max_version = :TLS1_3
client.min_version = :TLS1_2
client.ssl_version = nil
client.verify_callback = nil
client.verify_mode = OpenSSL::SSL::VERIFY_PEER
p client.ca_file, client.ca_path, client.cert, client.cert_store, client.ciphers, client.extra_chain_cert, client.key
p client.max_version, client.min_version, client.ssl_version, client.verify_callback, client.verify_mode
pool = Gem::Net::HTTP::Persistent.new(name: "example", pool_size: 1)
pool.ca_file = "other.pem"
pool.ca_path = "other"
pool.cert = nil
pool.cert_store = :fixture
pool.certificate = nil
pool.ciphers = nil
pool.extra_chain_cert = []
pool.key = nil
pool.max_version = :TLS1_3
pool.min_version = :TLS1_2
pool.private_key = nil
pool.ssl_version = nil
pool.verify_callback = nil
pool.verify_mode = OpenSSL::SSL::VERIFY_PEER
p pool.ca_file, pool.ca_path, pool.cert, pool.cert_store, pool.certificate, pool.ciphers, pool.extra_chain_cert
p pool.key, pool.max_version, pool.min_version, pool.private_key, pool.ssl_version, pool.verify_callback, pool.verify_mode
pool.ssl(client)
p client.use_ssl?, client.started?, client.ca_file, client.ca_path, client.cert_store
pool.shutdown
class FixtureProtocol < Gem::Net::Protocol
end
FixtureProtocol.protocol_param(:sample_limit, 42)
p FixtureProtocol.new.sample_limit
