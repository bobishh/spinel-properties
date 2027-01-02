# targets: Set#as_json Set#to_json Set.json_create
require "rubygems"
require "json/add/set"
value = Set.new([1, 2, 2])
fields = value.as_json
encoded = JSON.parse(value.to_json)
p [fields, encoded == fields, Set.json_create(encoded) == value]
