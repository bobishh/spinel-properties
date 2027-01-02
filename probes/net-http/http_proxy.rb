# targets: Net::HTTP.Proxy Net::HTTP.proxy_class? Net::HTTP.proxy_address Net::HTTP.proxy_port Net::HTTP#proxy? Net::HTTP#proxy_from_env? Net::HTTP#proxy_from_env= Net::HTTP#proxy_address Net::HTTP#proxy_address= Net::HTTP#proxy_port Net::HTTP#proxy_port= Net::HTTP#proxyaddr Net::HTTP#proxyport
require "net/http"
k = Net::HTTP.Proxy("proxy.invalid", 8080)
p [:class, k.proxy_class?, k.proxy_address, k.proxy_port]
c = Net::HTTP.new("service.invalid", 80, nil)
c.proxy_from_env = false
p [:direct, c.proxy?, c.proxy_from_env?, c.proxy_address, c.proxy_port]
c.proxy_address = "local.invalid"
c.proxy_port = 8181
p [:set, c.proxy?, c.proxy_address, c.proxy_port, c.proxyaddr, c.proxyport]
