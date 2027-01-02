# targets: JSON::Ext::Generator::GeneratorMethods::Array#to_json JSON::Ext::Generator::GeneratorMethods::FalseClass#to_json JSON::Ext::Generator::GeneratorMethods::Float#to_json JSON::Ext::Generator::GeneratorMethods::Hash#to_json JSON::Ext::Generator::GeneratorMethods::Integer#to_json JSON::Ext::Generator::GeneratorMethods::NilClass#to_json JSON::Ext::Generator::GeneratorMethods::Object#to_json JSON::Ext::Generator::GeneratorMethods::String#to_json JSON::Ext::Generator::GeneratorMethods::TrueClass#to_json
require "json"
class Label
  def to_s
    "fixed"
  end
end
[[], [nil, true], false, 2.5, {"a"=>0}, -3, nil, Label.new, "x\ny", true].each do |obj|
  p [obj.class, obj.to_json]
end
