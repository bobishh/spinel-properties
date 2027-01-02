# targets: Gem::Specification.array_attributes Gem::Specification.attribute_names Gem::Specification.non_nil_attributes Gem::Specification.required_attribute? Gem::Specification.required_attributes Gem::Specification.normalize_yaml_input
require "rubygems"
k = Gem::Specification
p [:attributes, k.attribute_names.map(&:to_s).sort, k.array_attributes.map(&:to_s).sort]
p [:nonnull, k.non_nil_attributes.map(&:to_s).sort, k.required_attributes.map(&:to_s).sort, k.required_attribute?(:name), k.required_attribute?(:authors), k.required_attribute?(:missing)]
["", "name: demo\n", "--- date: 2011-04-26 00:00:00.123Z\n", "x: !!null \n"].each { |input| p [input, k.normalize_yaml_input(input)] }
