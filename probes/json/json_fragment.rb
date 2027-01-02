# targets: JSON::Fragment#json JSON::Fragment#json= JSON::Fragment#to_json JSON::Fragment.[] JSON::Fragment.inspect JSON::Fragment.keyword_init? JSON::Fragment.members JSON::Fragment.new
require "json"
p [:definition, JSON::Fragment.members, JSON::Fragment.keyword_init?, JSON::Fragment.inspect]
x = JSON::Fragment.new("[1,2]")
p [:first, x.json, x.to_json, JSON::Fragment["false"].to_json]
x.json = "null"
p [:changed, x.json, JSON.generate([x])]
