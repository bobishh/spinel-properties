# targets: JSON::GenericObject#as_json JSON::GenericObject#to_hash JSON::GenericObject#to_json JSON::GenericObject#| JSON::GenericObject.[] JSON::GenericObject.dump JSON::GenericObject.from_hash JSON::GenericObject.json_creatable= JSON::GenericObject.json_creatable? JSON::GenericObject.json_create JSON::GenericObject.load
require "rubygems"
require "json"
require "json/generic_object"
original = JSON::GenericObject.json_creatable?
JSON::GenericObject.json_creatable = true
p [:enabled, original, JSON::GenericObject.json_creatable?]
JSON::GenericObject.json_creatable = false
value = JSON::GenericObject[name: "left"]
other = JSON::GenericObject[name: "right", rank: 3]
p [:merge, (value | other).to_hash]
p [:create, JSON::GenericObject.json_create(value.as_json).to_hash]
p [:fields, JSON.parse(value.to_json)]
nested = JSON::GenericObject.from_hash({"entries" => [{"type" => "sample"}]})
p [:nested, nested.entries.first.type]
data = JSON::GenericObject.dump({"active" => false})
p [:load, data, JSON::GenericObject.load(data).active]
