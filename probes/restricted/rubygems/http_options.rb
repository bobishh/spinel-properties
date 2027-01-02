# targets: Gem::Net::HTTP.default_port Gem::Net::HTTP.http_default_port Gem::Net::HTTP.https_default_port Gem::Net::HTTP.socket_type Gem::Net::HTTP.version_1_1? Gem::Net::HTTP.version_1_2 Gem::Net::HTTP.version_1_2? Gem::Net::HTTP.is_version_1_1? Gem::Net::HTTP.is_version_1_2? Gem::Net::HTTP.default_configuration= Gem::Net::HTTP.default_configuration Gem::Net::HTTP.newobj Gem::Net::HTTP#open_timeout Gem::Net::HTTP.Proxy Gem::Net::HTTP.proxy_class? Gem::Net::HTTP.proxy_address Gem::Net::HTTP.proxy_port Gem::Net::HTTP.proxy_user Gem::Net::HTTP.proxy_pass Gem::Net::HTTP.proxy_use_ssl Gem::Net::HTTP.new Gem::Net::HTTP#inspect Gem::Net::HTTP#address Gem::Net::HTTP#port Gem::Net::HTTP#active? Gem::Net::HTTP#started? Gem::Net::HTTP#proxy_uri Gem::Net::HTTP#set_debug_output Gem::Net::HTTP#ipaddr= Gem::Net::HTTP#local_host= Gem::Net::HTTP#local_port= Gem::Net::HTTP#close_on_empty_response= Gem::Net::HTTP#ignore_eof= Gem::Net::HTTP#continue_timeout= Gem::Net::HTTP#keep_alive_timeout= Gem::Net::HTTP#max_retries= Gem::Net::HTTP#open_timeout= Gem::Net::HTTP#read_timeout= Gem::Net::HTTP#write_timeout= Gem::Net::HTTP#ipaddr Gem::Net::HTTP#local_host Gem::Net::HTTP#local_port Gem::Net::HTTP#close_on_empty_response Gem::Net::HTTP#ignore_eof Gem::Net::HTTP#continue_timeout Gem::Net::HTTP#keep_alive_timeout Gem::Net::HTTP#max_retries Gem::Net::HTTP#read_timeout Gem::Net::HTTP#write_timeout Gem::Net::HTTP#response_body_encoding Gem::Net::HTTP#proxy_from_env= Gem::Net::HTTP#proxy_address= Gem::Net::HTTP#proxy_port= Gem::Net::HTTP#proxy_user= Gem::Net::HTTP#proxy_pass= Gem::Net::HTTP#proxy_use_ssl= Gem::Net::HTTP#proxy? Gem::Net::HTTP#proxy_from_env? Gem::Net::HTTP#proxy_address Gem::Net::HTTP#proxy_port Gem::Net::HTTP#proxy_user Gem::Net::HTTP#proxy_pass Gem::Net::HTTP#proxyaddr Gem::Net::HTTP#proxyport Gem::Net::HTTP#use_ssl= Gem::Net::HTTP#ssl_timeout= Gem::Net::HTTP#verify_hostname= Gem::Net::HTTP#verify_depth= Gem::Net::HTTP#use_ssl? Gem::Net::HTTP#ssl_timeout Gem::Net::HTTP#verify_hostname Gem::Net::HTTP#verify_depth Gem::Net::HTTP#peer_cert Gem::Net::HTTP#ca_file Gem::Net::HTTP#ca_path Gem::Net::HTTP#cert Gem::Net::HTTP#cert_store Gem::Net::HTTP#ciphers Gem::Net::HTTP#extra_chain_cert Gem::Net::HTTP#key Gem::Net::HTTP#max_version Gem::Net::HTTP#min_version Gem::Net::HTTP#ssl_version Gem::Net::HTTP#verify_callback Gem::Net::HTTP#verify_mode Gem::Net::HTTP#finish Gem::Net::HTTP#response_body_encoding=
require "rubygems"
require "rubygems/vendored_net_http"
require "stringio"
h = Gem::Net::HTTP
p h.default_port,h.http_default_port,h.https_default_port,h.socket_type.name
p h.version_1_1?,h.version_1_2,h.version_1_2?,h.is_version_1_1?,h.is_version_1_2?
h.default_configuration = {open_timeout:3}
p h.default_configuration
p h.newobj("example.invalid").open_timeout
proxy = h.Proxy("proxy.invalid",8080)
p proxy.proxy_class?,proxy.proxy_address,proxy.proxy_port,proxy.proxy_user,proxy.proxy_pass,proxy.proxy_use_ssl
client = h.new("example.invalid",80,nil)
p client.inspect,client.address,client.port,client.active?,client.started?,client.proxy_uri
client.set_debug_output(StringIO.new)
client.ipaddr = "192.0.2.1"
client.local_host = "192.0.2.2"
client.local_port = 4567
client.close_on_empty_response = true
client.ignore_eof = false
client.continue_timeout = 2
client.keep_alive_timeout = 3
client.max_retries = 2
client.open_timeout = 4
client.read_timeout = 6
client.write_timeout = 8
client.response_body_encoding = "UTF-8"
p client.ipaddr,client.local_host,client.local_port,client.close_on_empty_response,client.ignore_eof
p client.continue_timeout,client.keep_alive_timeout,client.max_retries,client.open_timeout,client.read_timeout,client.write_timeout,client.response_body_encoding.name
client.proxy_from_env = false
client.proxy_address = "proxy.invalid"
client.proxy_port = 8080
client.proxy_user = nil
client.proxy_pass = nil
client.proxy_use_ssl = false
p client.proxy?,client.proxy_from_env?,client.proxy_address,client.proxy_port,client.proxy_user,client.proxy_pass,client.proxyaddr,client.proxyport
client.use_ssl = true
client.ssl_timeout = 6
client.verify_hostname = true
client.verify_depth = 4
p client.use_ssl?,client.ssl_timeout,client.verify_hostname,client.verify_depth,client.peer_cert
p client.ca_file,client.ca_path,client.cert,client.cert_store,client.ciphers,client.extra_chain_cert,client.key,client.max_version,client.min_version,client.ssl_version,client.verify_callback,client.verify_mode
begin
  client.finish # outcome IOError
rescue IOError => ex
  p ex.message
end
