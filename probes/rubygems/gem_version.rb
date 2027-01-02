# targets: Gem::Version#<=> Gem::Version#approximate_recommendation Gem::Version#bump Gem::Version#canonical_segments Gem::Version#encode_with Gem::Version#eql? Gem::Version#freeze Gem::Version#hash Gem::Version#init_with Gem::Version#inspect Gem::Version#marshal_dump Gem::Version#prerelease? Gem::Version#pretty_print Gem::Version#release Gem::Version#segments Gem::Version#to_s Gem::Version#version Gem::Version#yaml_initialize Gem::Version.correct? Gem::Version.create Gem::Version.new Gem::Version#marshal_load
require "rubygems"
require "pp"
class SyntheticCoder
  attr_reader :map
  def initialize; @map = {}; end
  def tag; nil; end
  def add(k,v); @map[k] = v; end
end
k = Gem::Version
a = k.new("1.2.0")
["1.2", "1.2.1", "1.2.pre.3", "invalid"].each do |raw|
  p [:valid, raw, k.correct?(raw)]
  begin
    b = k.create(raw)
    p [:compare, b.to_s, b.version, a <=> b, a.eql?(b), b.hash == k.new(raw).hash]
    p [:parts, b.segments, b.canonical_segments, b.prerelease?, b.release.to_s, b.bump.to_s, b.approximate_recommendation]
  rescue ArgumentError => e
    p [:invalid, e.class]
  end
end
c = SyntheticCoder.new
a.encode_with(c)
x = k.allocate
x.init_with(c)
y = k.allocate
y.yaml_initialize(nil,c.map)
z = k.allocate
z.marshal_load(a.marshal_dump)
p [:copy, x.eql?(a), y.eql?(x), z.eql?(a), a.inspect, a.freeze.frozen?]
out = +""
q = PP.new(out)
a.pretty_print(q)
q.flush
p [:rendered, out]
begin
  k.allocate.marshal_load([false])
rescue TypeError => e
  p [:bad_data, e.class]
end
