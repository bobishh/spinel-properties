# targets: OpenStruct#Namespace! OpenStruct#TypeName!
require "rubygems"
require "racc/parser"
require "racc/grammar"
require "rbs"
require "ostruct"
record = OpenStruct.new(kind: "color")
p record.kind
["::Demo::Palette", "Item"].each do |type|
  p record.Namespace!(type).to_s
  name = record.TypeName!(type)
  p [name.namespace.to_s, name.name]
end
