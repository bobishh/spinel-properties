# targets: Psych::Visitors::RestrictedYAMLTree#accept Psych::Visitors::RestrictedYAMLTree#visit_Symbol
require "psych"
v = Psych::Visitors::RestrictedYAMLTree.create(permitted_symbols: [:label])
v.push(:label)
p [:permitted, v.tree.yaml]
begin
  other = Psych::Visitors::RestrictedYAMLTree.create
  other.push(:other)
  p [:denied, other.tree.yaml]
rescue Psych::DisallowedClass => e
  p [:denied, e.class]
end
