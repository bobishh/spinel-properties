# targets: OpenStruct#as_json OpenStruct#to_json OpenStruct#to_json! OpenStruct.json_create
require "rubygems"
require "json/add/ostruct"
value = OpenStruct.new(name: "sample", flag: false)
fields = value.as_json
encoded = JSON.parse(value.to_json)
p [fields, OpenStruct.json_create(encoded) == value, JSON.parse(value.to_json!)]
