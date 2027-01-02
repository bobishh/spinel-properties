# targets: Net::HTTP#ca_file= Net::HTTP#ca_path= Net::HTTP#cert Net::HTTP#cert= Net::HTTP#cert_store Net::HTTP#cert_store= Net::HTTP#ciphers Net::HTTP#ciphers= Net::HTTP#extra_chain_cert Net::HTTP#extra_chain_cert= Net::HTTP#key Net::HTTP#key= Net::HTTP#max_version= Net::HTTP#min_version= Net::HTTP#peer_cert Net::HTTP#proxy_pass Net::HTTP#proxy_pass= Net::HTTP#proxy_uri Net::HTTP#proxy_user Net::HTTP#proxy_user= Net::HTTP#ssl_version= Net::HTTP#verify_callback= Net::HTTP#verify_depth= Net::HTTP#verify_mode= Net::HTTP.proxy_pass Net::HTTP.proxy_user Net::HTTPHeader#basic_auth Net::HTTPHeader#proxy_basic_auth
require "net/http"
http = Net::HTTP.new("fixture.invalid", 80, nil)
http.ca_file = "fixture.pem"
http.ca_path = "fixture"
http.cert = :leaf
http.cert_store = :store
http.extra_chain_cert = [:issuer]
http.ciphers = "DEFAULT"
http.key = :placeholder
http.min_version = :TLS1_2
http.max_version = :TLS1_3
http.ssl_version = :TLSv1_2
http.verify_callback = ->(result, _) { result }
http.verify_depth = 2
http.verify_mode = 1
p [http.ca_file, http.ca_path, http.cert, http.cert_store, http.extra_chain_cert,
   http.ciphers, http.key, http.min_version, http.max_version, http.ssl_version,
   http.verify_callback.call(false, nil), http.verify_depth, http.verify_mode, http.peer_cert]
proxy = Net::HTTP::Proxy("proxy.invalid", 88, "sample", "demo")
p [proxy.proxy_user, proxy.proxy_pass]
http.proxy_user = "example"
http.proxy_pass = "fixture"
p [http.proxy_user, http.proxy_pass]
http.instance_variable_set(:@proxy_uri, URI("http://local.invalid:8080"))
p http.proxy_uri.port
request = Net::HTTP::Get.new("/")
request.basic_auth("sample", "demo")
request.proxy_basic_auth("example", "fixture")
p [request["authorization"], request["proxy-authorization"]]
