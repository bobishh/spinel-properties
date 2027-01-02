# targets: Set#encode_with Set#init_with
require "psych"
[Set[], Set[false, nil, "a"]].each do |items|
  fields = {}
  p [:write, items.encode_with(fields).equal?(fields), fields]
  restored = Set[99]
  restored.init_with(fields)
  p [:replace, restored.to_a, restored == items]
end
