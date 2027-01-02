# targets: Gem::S3URISigner::S3Config.members Gem::S3URISigner::S3Config.inspect Gem::S3URISigner::S3Config.keyword_init? Gem::S3URISigner::S3Config.[] Gem::S3URISigner::S3Config#region Gem::S3URISigner::S3Config.new Gem::S3URISigner::S3Config#region= Gem::S3URISigner::S3Config#access_key_id= Gem::S3URISigner::S3Config#secret_access_key= Gem::S3URISigner::S3Config#security_token= Gem::S3URISigner::S3Config#access_key_id Gem::S3URISigner::S3Config#secret_access_key Gem::S3URISigner::S3Config#security_token Gem::S3URISigner::ConfigurationError#to_s Gem::S3URISigner::InstanceProfileError#to_s Gem::RemoteFetcher#s3_uri_signer Gem::S3URISigner#uri Gem::S3URISigner#method Gem::S3URISigner#uri= Gem::S3URISigner#method=
require "rubygems"
require "rubygems/remote_fetcher"
require "rubygems/s3_uri_signer"
kind = Gem::S3URISigner
config = kind::S3Config
p config.members, config.inspect, config.keyword_init?
p config[nil, nil, nil, "sample"].region
settings = config.new
settings.region = "example"
settings.access_key_id = nil
settings.secret_access_key = nil
settings.security_token = nil
p settings.region, settings.access_key_id, settings.secret_access_key, settings.security_token
p kind::ConfigurationError.new("example").to_s, kind::InstanceProfileError.new("other").to_s
uri = Gem::URI.parse("s3://fixture/item")
fetcher = Gem::RemoteFetcher.new(:no_proxy)
descriptor = fetcher.s3_uri_signer(uri, "GET")
p descriptor.uri.path, descriptor.method
descriptor.uri = Gem::URI.parse("s3://fixture/other")
descriptor.method = "HEAD"
p descriptor.uri.path, descriptor.method
