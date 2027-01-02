# targets: CSV::Row#[] CSV::Row#dig CSV::Row#fetch CSV::Row#field CSV::Row#field? CSV::Row#fields CSV::Row#has_key? CSV::Row#header? CSV::Row#include? CSV::Row#index CSV::Row#key? CSV::Row#member? CSV::Row#values_at
require "csv"
r = CSV::Row.new(["a", "a", "b"], [nil, 2, [3]])
["a", "b", "absent"].each do |name|
  p [:lookup, r[name], r.field(name, 1), r.index(name), r.fetch(name, :none)]
  p [:membership, r.header?(name), r.has_key?(name), r.key?(name), r.include?(name), r.member?(name), r.field?(name)]
end
p [:many, r.fields(0, 1, -1), r.values_at("a", "b", 4), r.dig("b", 0), r.field?(2)]
begin
  r.fetch("absent")
rescue KeyError => e
  p [:absent, e.class]
end
