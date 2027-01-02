# targets: Gem::RemoteFetcher.fetcher Gem::RemoteFetcher#headers= Gem::RemoteFetcher#headers Gem::RemoteFetcher#https? Gem::RemoteFetcher#fetch_file Gem::RemoteFetcher#fetch_path Gem::RemoteFetcher#cache_update_path Gem::RemoteFetcher#close_all Gem::RemoteFetcher::FetchError#original_uri= Gem::RemoteFetcher::FetchError#uri= Gem::RemoteFetcher::FetchError#to_s Gem::RemoteFetcher::FetchError#original_uri Gem::RemoteFetcher::FetchError#uri Gem::Request.get_proxy_from_env Gem::Request.proxy_uri Gem::Request.create_with_proxy Gem::Request#proxy_uri Gem::Request#user_agent Gem::Request#cert_files Gem::Request.get_cert_files Gem::Request::ConnectionPools.client Gem::Request::ConnectionPools.client= Gem::Request::ConnectionPools#pool_for Gem::Request::HTTPPool#cert_files Gem::Request::HTTPPool#proxy_uri Gem::Request::HTTPPool#close_all Gem::Request::ConnectionPools#close_all Gem::SpecFetcher.fetcher= Gem::SpecFetcher.fetcher Gem::SpecFetcher#sources Gem::SpecFetcher#specs Gem::SpecFetcher#latest_specs Gem::SpecFetcher#prerelease_specs Gem::SpecFetcher#available_specs Gem::SpecFetcher#tuples_for Gem::SpecFetcher#detect Gem::SpecFetcher#search_for_dependency Gem::SpecFetcher#suggest_gems_from_name Gem::SpecFetcher#spec_for_dependency Gem::Resolver::IndexSet#find_all Gem::Resolver::IndexSet#pretty_print
require "rubygems"
require "rubygems/spec_fetcher"
require "rubygems/request"
require "rubygems/resolver"
require "pp"
File.write("fixture.txt","fixture data")
remote = Gem::RemoteFetcher.fetcher
remote.headers = {"X-Example"=>"sample"}
uri = Gem::URI::File.build(path:File.expand_path("fixture.txt"))
p remote.headers,remote.https?(uri),remote.fetch_file(uri),remote.fetch_path(uri),remote.cache_update_path(uri,"cache.txt"),File.read("cache.txt")
remote.close_all
web = Gem::URI.parse("http://example.invalid/")
err = Gem::RemoteFetcher::FetchError.new("missing",web)
err.original_uri = "http://example.invalid/first"
err.uri = "http://example.invalid/last"
p err.to_s,err.original_uri,err.uri
request = Gem::Request
p request.get_proxy_from_env,request.proxy_uri(:no_proxy)
proxy = request.proxy_uri("http://proxy.invalid:8080")
req = request.create_with_proxy(web,Gem::Net::HTTP::Get,nil,proxy)
p req.proxy_uri.to_s,req.user_agent.start_with?("RubyGems/"),req.cert_files == request.get_cert_files
pools = request::ConnectionPools
p pools.client.name
pools.client = Gem::Net::HTTP
all = pools.new(proxy,[])
pool = all.pool_for(web)
p pool.cert_files,pool.proxy_uri.to_s,pool.equal?(all.pool_for(web))
pool.close_all
all.close_all
sources = Gem::SourceList.from(["https://example.invalid/"])
source = sources.first
fetcher = Gem::SpecFetcher.new(sources)
Gem::SpecFetcher.fetcher = fetcher
p Gem::SpecFetcher.fetcher.equal?(fetcher),fetcher.sources.to_a
tuple = Gem::NameTuple.new("fixture",Gem::Version.new("1"),"ruby")
fetcher.specs[source.uri] = [tuple]
fetcher.latest_specs[source.uri] = [tuple]
fetcher.prerelease_specs[source.uri] = []
p fetcher.available_specs(:complete).first.values.flatten.map(&:name)
p fetcher.tuples_for(source,:released).map(&:name),fetcher.detect { |t| t.name == "fixture" }.size
dep = Gem::Dependency.new("fixture")
p fetcher.search_for_dependency(dep).first.size,fetcher.suggest_gems_from_name("fixtur")
p fetcher.spec_for_dependency(Gem::Dependency.new("other"))
index = Gem::Resolver::IndexSet.new
p index.find_all(Gem::Resolver::DependencyRequest.new(dep,nil)).map(&:name)
text = +""
q = PP.new(text)
q.guard_inspect_key { index.pretty_print(q) }
q.flush
p text.include?("fixture")
