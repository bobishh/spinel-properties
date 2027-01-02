# targets: Gem::Net::HTTP::Persistent#debug_output= Gem::Net::HTTP::Persistent#idle_timeout= Gem::Net::HTTP::Persistent#max_requests= Gem::Net::HTTP::Persistent#max_retries= Gem::Net::HTTP::Persistent#open_timeout= Gem::Net::HTTP::Persistent#read_timeout= Gem::Net::HTTP::Persistent#write_timeout= Gem::Net::HTTP::Persistent#keep_alive= Gem::Net::HTTP::Persistent#name Gem::Net::HTTP::Persistent#debug_output Gem::Net::HTTP::Persistent#idle_timeout Gem::Net::HTTP::Persistent#max_requests Gem::Net::HTTP::Persistent#max_retries Gem::Net::HTTP::Persistent#open_timeout Gem::Net::HTTP::Persistent#read_timeout Gem::Net::HTTP::Persistent#write_timeout Gem::Net::HTTP::Persistent#keep_alive Gem::Net::HTTP::Persistent#escape Gem::Net::HTTP::Persistent#unescape Gem::Net::HTTP::Persistent#normalize_uri Gem::Net::HTTP::Persistent#proxy_from_env Gem::Net::HTTP::Persistent#proxy= Gem::Net::HTTP::Persistent#proxy_uri Gem::Net::HTTP::Persistent#no_proxy Gem::Net::HTTP::Persistent#proxy_bypass? Gem::Net::HTTP::Persistent#headers Gem::Net::HTTP::Persistent#override_headers Gem::Net::HTTP::Persistent#request_setup Gem::Net::HTTP::Persistent#http_version Gem::Net::HTTP::Persistent#http_versions Gem::Net::HTTP::Persistent#socket_options Gem::Net::HTTP::Persistent#timeout_key Gem::Net::HTTP::Persistent#reconnect Gem::Net::HTTP::Persistent#reconnect_ssl Gem::Net::HTTP::Persistent#ssl_timeout= Gem::Net::HTTP::Persistent#verify_depth= Gem::Net::HTTP::Persistent#verify_hostname= Gem::Net::HTTP::Persistent#reuse_ssl_sessions= Gem::Net::HTTP::Persistent#generation Gem::Net::HTTP::Persistent#ssl_generation Gem::Net::HTTP::Persistent#ssl_timeout Gem::Net::HTTP::Persistent#verify_depth Gem::Net::HTTP::Persistent#verify_hostname Gem::Net::HTTP::Persistent#reuse_ssl_sessions Gem::Net::HTTP::Persistent#certificate Gem::Net::HTTP::Persistent#cert Gem::Net::HTTP::Persistent#ca_file Gem::Net::HTTP::Persistent#ca_path Gem::Net::HTTP::Persistent#cert_store Gem::Net::HTTP::Persistent#ciphers Gem::Net::HTTP::Persistent#extra_chain_cert Gem::Net::HTTP::Persistent#private_key Gem::Net::HTTP::Persistent#key Gem::Net::HTTP::Persistent#max_version Gem::Net::HTTP::Persistent#min_version Gem::Net::HTTP::Persistent#ssl_version Gem::Net::HTTP::Persistent#verify_callback Gem::Net::HTTP::Persistent#verify_mode Gem::Net::HTTP::Persistent::TimedStackMulti.hash_of_arrays Gem::Net::HTTP::Persistent#pool Gem::Net::HTTP::Persistent::Pool#key Gem::Net::HTTP::Persistent::Pool#available Gem::Net::HTTP::Persistent::TimedStackMulti#length Gem::Net::HTTP::Persistent::TimedStackMulti#empty? Gem::Net::HTTP::Persistent::Pool#checkout Gem::Net::HTTP::Persistent::Connection#http Gem::Net::HTTP::Persistent::Connection#http= Gem::Net::HTTP::Persistent::Connection#requests= Gem::Net::HTTP::Persistent::Connection#last_use= Gem::Net::HTTP::Persistent::Connection#ssl_generation= Gem::Net::HTTP::Persistent::Connection#requests Gem::Net::HTTP::Persistent::Connection#last_use Gem::Net::HTTP::Persistent::Connection#ssl_generation Gem::Net::HTTP::Persistent#expired? Gem::Net::HTTP::Persistent::Connection#reset Gem::Net::HTTP::Persistent::Connection#ressl Gem::Net::HTTP::Persistent::Connection#finish Gem::Net::HTTP::Persistent::Connection#close Gem::Net::HTTP::Persistent#finish Gem::Net::HTTP::Persistent::Pool#checkin Gem::Net::HTTP::Persistent#reload Gem::Net::HTTP::Persistent#shutdown Gem::Net::HTTP::Persistent::Pool#shutdown
require "rubygems"
require "bundler/vendored_persistent"
require "stringio"
k = Gem::Net::HTTP::Persistent
client = k.new(name:"examples",pool_size:1)
client.debug_output = StringIO.new
client.idle_timeout = 2
client.max_requests = 3
client.max_retries = 1
client.open_timeout = 4
client.read_timeout = 5
client.write_timeout = 6
client.keep_alive = 10
p client.name,client.debug_output.string,client.idle_timeout,client.max_requests,client.max_retries,client.open_timeout,client.read_timeout,client.write_timeout,client.keep_alive
p client.unescape(client.escape("one two")),client.normalize_uri("example.invalid")
p client.proxy_from_env
client.proxy = Gem::URI.parse("http://proxy.invalid:8080/?no_proxy=example.invalid")
p client.proxy_uri.to_s,client.no_proxy,client.proxy_bypass?("example.invalid",80),client.proxy_bypass?("other.invalid",80)
client.headers["X-Example"] = "1"
client.override_headers["X-Example"] = "2"
uri = Gem::URI.parse("http://example.invalid/test")
req = client.request_setup(uri)
p req.method,req.path,req["x-example"],req["keep-alive"],client.http_version(uri),client.http_versions,client.socket_options.is_a?(Array),client.timeout_key
client.reconnect
client.reconnect_ssl
client.ssl_timeout = 4
client.verify_depth = 4
client.verify_hostname = true
client.reuse_ssl_sessions = false
p client.generation,client.ssl_generation,client.ssl_timeout,client.verify_depth,client.verify_hostname,client.reuse_ssl_sessions
p client.certificate,client.cert,client.ca_file,client.ca_path,client.cert_store,client.ciphers,client.extra_chain_cert,client.private_key,client.key,client.max_version,client.min_version,client.ssl_version,client.verify_callback,client.verify_mode.class.name
p k::TimedStackMulti.hash_of_arrays[:example]
pool = client.pool
p pool.key.start_with?("current-"),pool.available.length,pool.available.empty?
args = ["example.invalid",80,nil]
c = pool.checkout(args)
p c.http.address,pool.available.empty?
c.http = Gem::Net::HTTP.new("other.invalid",80,nil)
c.requests = 3
c.last_use = Time.at(123)
c.ssl_generation = 2
p c.http.address,c.requests,c.last_use.to_i,c.ssl_generation,client.expired?(c)
c.reset
c.ressl(3)
c.finish
c.close
client.finish(c)
p c.requests,c.ssl_generation
pool.checkin(args)
p pool.available.length
client.reload
client.shutdown
other = k.new(name:"empty",pool_size:1)
other.pool.shutdown { |item| item.close }
