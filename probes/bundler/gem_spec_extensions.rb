# targets: Gem::BetterPermissionError#data
require "bundler"
k = Gem::StubSpecification
s = k.gemspec_stub("fixture.gemspec","fixture","fixture/gems")
line = k::StubLine.new("# stub: fixture 1.0 ruby lib", [])
s.instance_variable_set(:@data, line)
p [:data, s.data.equal?(line), s.data.full_name]
