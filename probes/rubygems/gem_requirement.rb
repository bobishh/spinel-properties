# targets: Gem::Requirement#== Gem::Requirement#=== Gem::Requirement#=~ Gem::Requirement#as_list Gem::Requirement#concat Gem::Requirement#encode_with Gem::Requirement#exact? Gem::Requirement#for_lockfile Gem::Requirement#hash Gem::Requirement#init_with Gem::Requirement#marshal_dump Gem::Requirement#none? Gem::Requirement#prerelease? Gem::Requirement#pretty_print Gem::Requirement#requirements Gem::Requirement#satisfied_by? Gem::Requirement#specific? Gem::Requirement#to_s Gem::Requirement#yaml_initialize Gem::Requirement.create Gem::Requirement.default Gem::Requirement.default_prerelease Gem::Requirement.parse Gem::Requirement.source_set Gem::Requirement#marshal_load
require "rubygems"
require "pp"
class RequirementCoder
  attr_reader :map
  def initialize; @map = {}; end
  def tag; nil; end
  def add(k,v); @map[k] = v; end
end
k = Gem::Requirement
r = k.create("~> 2.1")
r.concat(["!= 2.2", "!= 2.2"])
p [:defaults, k.default.none?, k.default_prerelease.to_s, k.source_set.equal?(k.source_set), k.parse("> 1").map(&:to_s)]
p [:range, r.as_list, r.to_s, r.requirements.size, r.exact?, r.specific?, r.prerelease?, r.for_lockfile]
["2.1","2.2","2.3.a","3.0"].each do |v|
  version = Gem::Version.new(v)
  p [v, r.satisfied_by?(version), r === version, r =~ version]
end
c = RequirementCoder.new
r.encode_with(c)
x = k.allocate
x.init_with(c)
y = k.allocate
y.yaml_initialize(nil, c.map)
z = k.allocate
z.marshal_load(r.marshal_dump)
p [:copy, x == r, y == x, z == r, r.hash == x.hash]
out = +""
q = PP.new(out)
r.pretty_print(q)
q.flush
p [:rendered, out]
begin
  k.parse(">> 1")
rescue ArgumentError => e
  p [:bad, e.class]
end
