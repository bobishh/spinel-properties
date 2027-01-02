# targets: Gem::Net::HTTP::Persistent#start Gem::Net::HTTP::Persistent#connection_for Gem::Net::HTTP::Persistent#reset Gem::Net::HTTP::Persistent#request Gem::Net::HTTP::Persistent.detect_idle_timeout Gem::RemoteFetcher#fetch_https
require "rubygems"
require "bundler/vendored_persistent"
require "rubygems/remote_fetcher"
class Gem::Net::HTTP
  def start
    @started = true
    self
  end
  def finish
    @started = false
  end
  def request(request)
    Gem::Net::HTTPOK.new("1.1", "200", "OK")
  end
end
client = Gem::Net::HTTP::Persistent.new(name: "sample", pool_size: 1)
uri = Gem::URI.parse("http://example.invalid/resource")
http = Gem::Net::HTTP.new(uri.host, uri.port, nil)
client.start(http)
p http.started?
http.finish
client.connection_for(uri) do |connection|
  client.reset(connection)
  p connection.http.started?, connection.requests
end
p client.request(uri).code, client.http_version(uri)
client.shutdown
begin
  p Gem::Net::HTTP::Persistent.detect_idle_timeout(uri, 0) # outcome NameError
rescue NameError => error
  p error.name
end
fetcher = Gem::RemoteFetcher.new(:no_proxy)
def fetcher.request(uri, kind, modified)
  Gem::Net::HTTPOK.new("1.1", "200", "OK")
end
p fetcher.fetch_https(Gem::URI.parse("https://example.invalid/"), nil, true).code
