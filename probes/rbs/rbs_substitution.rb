# targets: RBS::Substitution#+ RBS::Substitution#[] RBS::Substitution#add RBS::Substitution#apply RBS::Substitution#empty? RBS::Substitution#instance_type RBS::Substitution#instance_type= RBS::Substitution#mapping RBS::Substitution#without RBS::Substitution.build
require "rbs"
require "json"
a = RBS::Types::Variable.build(:A)
value = RBS::Parser.parse_type("String")
s = RBS::Substitution.build([:A], [value])
p [:initial, s.empty?, s.mapping.keys, s.apply(a).to_s, s[a].to_s, s.without(:A).empty?]
other = RBS::Substitution.new
other.add(from: :B, to: value)
s.instance_type = value
p [:combined, (s + other).mapping.keys, s.instance_type.to_s, s.apply(RBS::Parser.parse_type("instance")).to_s]
