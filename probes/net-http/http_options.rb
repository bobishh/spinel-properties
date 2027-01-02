# targets: Net::HTTP#ssl_timeout Net::HTTP#ssl_timeout= Net::HTTP#use_ssl? Net::HTTP#use_ssl= Net::HTTP#verify_hostname Net::HTTP#verify_hostname= Net::HTTP#proxy_use_ssl= Net::HTTP#min_version Net::HTTP#max_version Net::HTTP#ssl_version Net::HTTP#verify_mode Net::HTTP#verify_callback Net::HTTP#verify_depth Net::HTTP#ca_file Net::HTTP#ca_path Net::HTTP.proxy_use_ssl
require "net/http"

client = Net::HTTP.new("example.invalid", 80, nil)
p [:initial, client.started?, client.use_ssl?, client.ssl_timeout]
p [:defaults, client.min_version, client.max_version, client.ssl_version, client.verify_hostname]
p [:unset, client.verify_mode.nil?, client.verify_callback.nil?, client.verify_depth.nil?, client.ca_file.nil?, client.ca_path.nil?]
client.ssl_timeout = 7
client.use_ssl = true
client.verify_hostname = true
p [:options, client.ssl_timeout, client.use_ssl?, client.verify_hostname, client.started?]
proxy = Net::HTTP.Proxy("proxy.invalid", 8443, nil, nil, true)
client.proxy_use_ssl = proxy.proxy_use_ssl
p [:proxy, Net::HTTP.proxy_use_ssl, proxy.proxy_use_ssl, client.proxy?, client.started?]
