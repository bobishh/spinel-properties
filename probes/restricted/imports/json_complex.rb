# targets: Complex#as_json Complex#to_json Complex.json_create
require "rubygems"
require "json/add/complex"
value = Complex(2, -3)
fields = value.as_json
encoded = JSON.parse(value.to_json)
p [fields, encoded == fields, Complex.json_create(encoded) == value]
