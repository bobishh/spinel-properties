# targets: Exception#as_json Exception#to_json Exception.json_create
require "json/add/exception"
e=Exception.new("message")
e.set_backtrace(["sample.rb:1"])
h=e.as_json
p [h,e.to_json]
copy=Exception.json_create(h)
p [copy.message,copy.backtrace]
