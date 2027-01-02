# targets: Net::HTTPHeader#chunked? Net::HTTPHeader#connection_close? Net::HTTPHeader#connection_keep_alive? Net::HTTPHeader#content_length Net::HTTPHeader#content_length= Net::HTTPHeader#content_range Net::HTTPHeader#content_type Net::HTTPHeader#content_type= Net::HTTPHeader#main_type Net::HTTPHeader#range Net::HTTPHeader#range= Net::HTTPHeader#range_length Net::HTTPHeader#set_content_type Net::HTTPHeader#set_range Net::HTTPHeader#sub_type Net::HTTPHeader#type_params
require "net/http"
h = Net::HTTP::Get.new("/")
p [:empty, h.content_length, h.content_type, h.range, h.chunked?]
h.content_length = 5
h.content_type = "text/plain"
h.set_content_type("application/json", {"charset"=>"utf-8"})
p [:metadata, h.content_length, h.content_type, h.main_type, h.sub_type, h.type_params]
h.range = 1...5
p [:range, h.range]
h.set_range(2, 3)
h["content-range"] = "bytes 2-4/10"
p [:range, h.range, h.content_range, h.range_length]
h["connection"] = "keep-alive"
h["transfer-encoding"] = "chunked"
p [:headers, h.connection_close?, h.connection_keep_alive?, h.chunked?]
