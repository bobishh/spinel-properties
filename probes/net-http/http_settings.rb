# targets: Net::HTTP.new Net::HTTP.newobj Net::HTTP.default_configuration Net::HTTP.default_configuration= Net::HTTP.default_port Net::HTTP.http_default_port Net::HTTP.https_default_port Net::HTTP.is_version_1_1? Net::HTTP.is_version_1_2? Net::HTTP.version_1_1? Net::HTTP.version_1_2 Net::HTTP.version_1_2? Net::HTTP.socket_type Net::HTTP#active? Net::HTTP#address Net::HTTP#port Net::HTTP#started? Net::HTTP#inspect Net::HTTP#set_debug_output Net::HTTP#finish Net::HTTP#close_on_empty_response Net::HTTP#close_on_empty_response= Net::HTTP#continue_timeout Net::HTTP#continue_timeout= Net::HTTP#ignore_eof Net::HTTP#ignore_eof= Net::HTTP#ipaddr Net::HTTP#ipaddr= Net::HTTP#keep_alive_timeout Net::HTTP#keep_alive_timeout= Net::HTTP#local_host Net::HTTP#local_host= Net::HTTP#local_port Net::HTTP#local_port= Net::HTTP#max_retries Net::HTTP#max_retries= Net::HTTP#open_timeout Net::HTTP#open_timeout= Net::HTTP#read_timeout Net::HTTP#read_timeout= Net::HTTP#response_body_encoding Net::HTTP#write_timeout Net::HTTP#write_timeout= Net::HTTP#response_body_encoding=
require "net/http"
require "stringio"
h = Net::HTTP
p [:defaults, h.default_port, h.http_default_port, h.https_default_port, h.socket_type]
p [:version, h.is_version_1_1?, h.is_version_1_2?, h.version_1_1?, h.version_1_2?, h.version_1_2]
h.default_configuration = h.default_configuration
c = h.new("example.invalid", 8080, nil)
p [:client, c.address, c.port, c.inspect, c.active?, c.started?, h.newobj("example.invalid").started?]
log = StringIO.new
c.set_debug_output(log)
c.open_timeout = 1
c.read_timeout = 2
c.write_timeout = 3
c.keep_alive_timeout = 4
c.continue_timeout = nil
c.max_retries = 0
p [:timeouts, c.open_timeout, c.read_timeout, c.write_timeout, c.keep_alive_timeout, c.continue_timeout, c.max_retries]
c.ipaddr = "192.0.2.1"
c.local_host = "192.0.2.2"
c.local_port = 1234
c.close_on_empty_response = true
c.ignore_eof = false
c.response_body_encoding = "UTF-8"
p [:local, c.ipaddr, c.local_host, c.local_port, c.close_on_empty_response, c.ignore_eof, c.response_body_encoding, log.string]
begin
  c.finish
rescue IOError => e
  p [:inactive, e.class]
end
