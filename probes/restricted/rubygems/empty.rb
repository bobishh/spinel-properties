# targets: Gem::S3URISigner#sign
require "rubygems/s3_uri_signer"
require "uri"
def Gem.configuration
  {}
end
uri=URI.parse("s3://example.invalid/book")
begin
  Gem::S3URISigner.new(uri,"GET").sign
rescue Gem::S3URISigner::ConfigurationError => e
  p e.class
end
