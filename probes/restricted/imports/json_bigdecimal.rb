# targets: BigDecimal#as_json BigDecimal#to_json BigDecimal.json_create
require "rubygems"
require "json/add/bigdecimal"
value = BigDecimal("3.125")
fields = value.as_json
encoded = JSON.parse(value.to_json)
p [fields[JSON.create_id], encoded == fields, BigDecimal.json_create(encoded) == value]
