# targets: Gem::RemoteFetcher#fetch_s3
require "rubygems"
require "rubygems/remote_fetcher"
require "rubygems/s3_uri_signer"
fetcher = Gem::RemoteFetcher.new(:no_proxy)
def fetcher.s3_uri_signer(*)
  raise Gem::S3URISigner::ConfigurationError, "missing configuration"
end
begin
  fetcher.fetch_s3(Gem::URI.parse("s3://fixture/item")) # outcome Gem::RemoteFetcher::FetchError
rescue Gem::RemoteFetcher::FetchError => error
  p error.message
end
