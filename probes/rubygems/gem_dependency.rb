# targets: Gem::Dependency#<=> Gem::Dependency#== Gem::Dependency#=== Gem::Dependency#=~ Gem::Dependency#encode_with Gem::Dependency#eql? Gem::Dependency#hash Gem::Dependency#identity Gem::Dependency#inspect Gem::Dependency#latest_version? Gem::Dependency#match? Gem::Dependency#matches_spec? Gem::Dependency#merge Gem::Dependency#name Gem::Dependency#name= Gem::Dependency#prerelease= Gem::Dependency#prerelease? Gem::Dependency#pretty_print Gem::Dependency#requirement Gem::Dependency#requirements_list Gem::Dependency#runtime? Gem::Dependency#specific? Gem::Dependency#to_s Gem::Dependency#type
require "rubygems"
require "pp"
class Fields
  attr_reader :keys
  def initialize; @keys = []; end
  def add(k,v); @keys << k; end
end
k = Gem::Dependency
d = k.new("demo", "~> 1.0")
b = k.new("demo", "!= 1.2")
a = d.dup
p [:same, d == a, d.eql?(a), d.hash == a.hash, d == b, d <=> b]
p [:requirements, d.name, d.requirement.to_s, d.type, d.runtime?, d.specific?, d.latest_version?, d.identity]
m = d.merge(b)
p [:merged, m.requirements_list, m.inspect, m.to_s]
["1.1","1.2","1.3.a","2.0"].each do |version|
  s = Gem::Specification.new("demo", version)
  p [version, m === s, m =~ s, m.match?(s), m.matches_spec?(s)]
end
m.prerelease = true
m.name = "renamed"
p [:renamed, m.name, m.prerelease?, m.match?("renamed", "1.3.a")]
c = Fields.new
m.encode_with(c)
out = +""
q = PP.new(out)
m.pretty_print(q)
q.flush
p [:print, c.keys, out]
