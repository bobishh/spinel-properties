# targets: Gem::StubSpecification::StubLine#extensions Gem::StubSpecification::StubLine#full_name Gem::StubSpecification::StubLine#name Gem::StubSpecification::StubLine#platform Gem::StubSpecification::StubLine#require_paths Gem::StubSpecification::StubLine#version
require "rubygems/stub_specification"
["# stub: sample 1.2 ruby lib", "# stub: sample invalid x86_64-linux lib\x00ext"].each do |line|
  s = Gem::StubSpecification::StubLine.new(line, [])
  p [s.name,s.version.to_s,s.platform.to_s,s.full_name,s.require_paths,s.extensions]
end
