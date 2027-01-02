# targets: Rational#as_json Rational#to_json Rational.json_create
require "rubygems"
require "json/add/rational"
value = Rational(-6, 8)
fields = value.as_json
encoded = JSON.parse(value.to_json)
p [fields, encoded == fields, Rational.json_create(encoded) == value]
