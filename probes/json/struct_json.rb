# targets: Struct#as_json Struct#to_json Struct.json_create
require "json/add/core"
Pair = Struct.new(:key, :value)
x = Pair.new("foo", false)
p [:encoding, x.as_json, x.to_json]
p [:fields, Pair.json_create({"v" => [nil, 0]}).to_a]
