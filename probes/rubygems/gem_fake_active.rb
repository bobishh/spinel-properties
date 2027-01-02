# targets: Gem::StubSpecification#activated? Gem.loaded_specs
require "rubygems"
stub = Gem::StubSpecification.gemspec_stub("demo.gemspec","fixture","fixture/gems")
line = Gem::StubSpecification::StubLine.new("# stub: fixture_demo 1.0 ruby lib", [])
stub.instance_variable_set(:@data, line)
p [:inactive, Gem.loaded_specs.key?("fixture_demo"), stub.activated?]
