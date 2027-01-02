# targets: Gem::Specification#<=> Gem::Specification#== Gem::Specification#eql? Gem::Specification#hash Gem::Specification#original_name Gem::Specification#file_name Gem::Specification#name_tuple Gem::Specification#sort_obj Gem::Specification#spec_name Gem::Specification#to_s Gem::Specification#to_spec Gem::Specification#inspect Gem::Specification#stubbed? Gem::Specification#activated Gem::Specification#activated= Gem::Specification#activated? Gem::Specification#internal_init Gem::Specification#method_missing Gem::Specification#removed_method_calls Gem::Specification#default_value Gem::Specification#reset_nil_attributes_to_default Gem::Specification#satisfies_requirement? Gem::Specification#source
require "rubygems"
k = Gem::Specification
s = k.new("demo","1.2")
b = k.new("demo","2.0")
s.date = b.date = "2024-01-01"
a = s.dup
p [:equality, s == a, s.eql?(a), s.hash == a.hash, s == b, s <=> b, s.sort_obj.map(&:to_s)]
p [:identity, s.original_name, s.file_name, s.name_tuple.full_name, s.spec_name, s.to_s, s.to_spec.equal?(s), s.inspect.include?("demo"), s.stubbed?, s.source.class]
p [:active, s.activated, s.activated?, s.satisfies_requirement?(Gem::Dependency.new("demo","< 2"))]
s.activated = true
p [:after, s.activated?]
s.method_missing(:mark_version)
p [:removed, s.removed_method_calls, s.default_value(:bindir)]
s.internal_init
s.reset_nil_attributes_to_default
p [:reset, s.bindir, s.activated?]
