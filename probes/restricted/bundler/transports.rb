# targets: Bundler::Index#spec_names Bundler::Fetcher.disable_endpoint= Bundler::Fetcher.api_timeout= Bundler::Fetcher.max_retries= Bundler::Fetcher.redirect_limit= Bundler::Fetcher.disable_endpoint Bundler::Fetcher.api_timeout Bundler::Fetcher.max_retries Bundler::Fetcher.redirect_limit Bundler::Fetcher::Downloader#connection Bundler::Fetcher::Downloader#redirect_limit Bundler::Fetcher::Downloader#request Bundler::Fetcher::Downloader#fetch Bundler::Fetcher::Dependency#available? Bundler::Fetcher::Base#fetch_uri Bundler::Fetcher::Base#remote_uri Bundler::Fetcher::Base#downloader Bundler::Fetcher::Dependency#dependency_api_uri Bundler::Fetcher::Dependency#api_fetcher? Bundler::Fetcher::Dependency#specs Bundler::Fetcher::Dependency#dependency_specs Bundler::Fetcher::Dependency#unmarshalled_dep_gems Bundler::Fetcher::Dependency#get_formatted_specs_and_deps Bundler::Fetcher::Base#remote Bundler::Fetcher::Base#gem_remote_fetcher Bundler::Fetcher::Base#available? Bundler::Fetcher::Base#api_fetcher? Bundler::Fetcher::Base#display_uri Bundler::Fetcher::Base#release_resolution_memory! Bundler::Fetcher::Index#specs Bundler::Fetcher::CompactIndex.compact_index_request Bundler::Fetcher::CompactIndex#api_fetcher? Bundler::Fetcher::CompactIndex#available? Bundler::Fetcher::CompactIndex::ClientFetcher.new Bundler::Fetcher::CompactIndex::ClientFetcher#call Bundler::Fetcher::CompactIndex::ClientFetcher#fetcher Bundler::Fetcher::CompactIndex#specs Bundler::Fetcher::CompactIndex#specs_for_names Bundler::Fetcher::CompactIndex#release_resolution_memory! Bundler::Fetcher::CompactIndex::ClientFetcher.[] Bundler::Fetcher::CompactIndex::ClientFetcher#fetcher= Bundler::Fetcher::CompactIndex::ClientFetcher#ui= Bundler::Fetcher::CompactIndex::ClientFetcher.members Bundler::Fetcher::CompactIndex::ClientFetcher.keyword_init? Bundler::Fetcher::CompactIndex::ClientFetcher.inspect Bundler::Fetcher::CompactIndex::ClientFetcher#ui Bundler::Fetcher#uri Bundler::Fetcher#inspect Bundler::Fetcher#http_proxy Bundler::Fetcher#user_agent Bundler::Fetcher#api_fetcher? Bundler::Fetcher#gem_remote_fetcher Bundler::Fetcher#fetch_spec Bundler::Fetcher#specs_with_retry Bundler::Fetcher#specs Bundler::Fetcher#release_resolution_memory! Bundler::SecureRandom.bytes Bundler::SecureRandom.gen_random
ENV["BUNDLE_GEMFILE"] = File.expand_path("Gemfile")
ENV["BUNDLE_USER_HOME"] = File.expand_path("user")
File.write("Gemfile","gem 'demo'")
require "rubygems"
require "bundler"
require "bundler/definition"
require "bundler/fetcher"
require "bundler/compact_index_client"
require "bundler/endpoint_specification"
require "bundler/vendor/securerandom/lib/securerandom"
Bundler.ui = Bundler::UI::Silent.new
settings = Bundler.settings
def settings.processor_count
  1
end
settings.set_command_option(:retry,0)
klass = Bundler::Fetcher
klass.disable_endpoint = false
klass.api_timeout = 4
klass.max_retries = 1
klass.redirect_limit = 3
p [klass.disable_endpoint,klass.api_timeout,klass.max_retries,klass.redirect_limit]
# Return fixture data without a socket or an HTTP connection.
class FixtureConnection
  def proxy_uri
    nil
  end
  def request(uri, request)
    raise unless uri.host == "example.invalid"
    data = case uri.path
    when "/api/v1/dependencies"
      Marshal.dump([{name: "demo", number: "1.2", platform: "ruby", dependencies: []}])
    when "/versions"
      "demo 1.2 checksum\n"
    when "/info/demo"
      "1.2 |ruby:>= 2.0\n"
    when /demo-1.2.gemspec.rz/
      Zlib::Deflate.deflate(Marshal.dump(Gem::Specification.new("demo","1.2")))
    else
      raise ArgumentError, uri.path
    end
    result = Gem::Net::HTTPOK.new("1.1","200","OK")
    result.body = data
    result.instance_variable_set(:@read,true)
    result
  end
end
class FixtureFetcher < Bundler::Fetcher
  self.redirect_limit = 3
  private
  def connection
    @connection ||= FixtureConnection.new
  end
  def gemspec_cached_path(name)
    nil
  end
end
url = Gem::URI("https://example.invalid/")
remote = Struct.new(:uri,:anonymized_uri,:original_uri,:cache_slug).new(url,url,nil,"sample")
download = klass::Downloader.new(FixtureConnection.new,3)
p [download.connection.class.name,download.redirect_limit,download.request(url+"versions",{}).code,download.fetch(url+"versions").body] # outcome=test_double
dep = klass::Dependency.new(download,remote,url,nil)
p [dep.available?.code,dep.api_fetcher?,dep.remote_uri.to_s,dep.fetch_uri.to_s,dep.dependency_api_uri(["one","two"]).to_s,dep.specs(["demo"])] # outcome=test_double
idx = klass::Index.new(download,remote,url,nil)
p [idx.remote == remote,idx.gem_remote_fetcher,idx.available?,idx.api_fetcher?,idx.display_uri.to_s,idx.downloader == download]
idx.release_resolution_memory!
integration = Bundler.rubygems
def integration.fetch_all_remote_specs(remote, fetcher)
  [["demo","1.2","ruby"]]
end
p idx.specs(["demo"]) # outcome=test_double
compact = klass::CompactIndex.new(download,remote,url,nil)
p [compact.api_fetcher?,compact.available?,compact.specs(["demo"])] # outcome=test_double
compact.release_resolution_memory!
client = klass::CompactIndex::ClientFetcher
pair = client[compact,Bundler.ui]
pair.fetcher = compact
pair.ui = Bundler.ui
p [client.members,client.keyword_init?,client.inspect,pair.ui.class.name,pair.fetcher == compact,pair == client.new(compact,Bundler.ui)]
p pair.call("versions",{}).body # outcome=test_double
f = FixtureFetcher.new(remote)
p [f.uri.to_s,f.inspect.include?(url.host),f.http_proxy,f.user_agent.start_with?("bundler/"),f.api_fetcher?,f.gem_remote_fetcher.class.name] # outcome=test_double
p f.fetch_spec(["demo","1.2","ruby"]).name # outcome=test_double
p f.specs_with_retry(["demo"],Bundler::Source::Rubygems.new).spec_names # outcome=test_double
f.release_resolution_memory!
p [Bundler::SecureRandom.bytes(12).bytesize,Bundler::SecureRandom.gen_random(5).bytesize]
