# targets: URI::File.build URI::File#set_host URI::File#set_port
require "uri"
x = URI::File.build(path: "/item")
p [:initial, x.to_s]
x.set_host("localhost")
x.set_port(80)
p [:canonical, x.host, x.port, x.to_s]
