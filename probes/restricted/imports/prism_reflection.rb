# targets: Prism::Reflection.fields_for Prism::Reflection::Field#name Prism::Reflection::FlagsField#flags
require "rubygems"
require "prism"
require "prism/reflection"
[Prism::ArrayNode, Prism::TrueNode].each do |node|
  fields = Prism::Reflection.fields_for(node)
  p fields.map { |field| [field.name, field.is_a?(Prism::Reflection::FlagsField) ? field.flags : nil] }
end
