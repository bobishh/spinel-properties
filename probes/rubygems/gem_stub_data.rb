# targets: Gem::StubSpecification#<=> Gem::StubSpecification#== Gem::StubSpecification#eql? Gem::StubSpecification#extensions Gem::StubSpecification#full_name Gem::StubSpecification#hash Gem::StubSpecification#name Gem::StubSpecification#platform Gem::StubSpecification#raw_require_paths Gem::StubSpecification#sort_obj Gem::StubSpecification#spec Gem::StubSpecification#stubbed? Gem::StubSpecification#to_spec Gem::StubSpecification#valid? Gem::StubSpecification#version
require "rubygems"
k = Gem::StubSpecification
a = k.gemspec_stub("sample.gemspec","fixture","fixture/gems")
data = k::StubLine.new("# stub: demo 2.0 ruby lib", [])
spec = Gem::Specification.new("demo","2.0")
a.instance_variable_set(:@data, data)
a.instance_variable_set(:@spec, spec)
b = a.dup
p [:header, a.name, a.full_name, a.version.to_s, a.platform.to_s, a.extensions, a.raw_require_paths, a.stubbed?, a.valid?.equal?(data)]
p [:equality, a == b, a.eql?(b), a.hash == b.hash, a <=> b, a.sort_obj.map(&:to_s)]
p [:spec, a.spec.equal?(spec), a.to_spec.equal?(spec)]
