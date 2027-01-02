# targets: Gem::StubSpecification.default_gemspec_stub Gem::StubSpecification.gemspec_stub Gem::StubSpecification#base_dir Gem::StubSpecification#gems_dir Gem::StubSpecification#default_gem? Gem::StubSpecification#build_extensions Gem::StubSpecification#missing_extensions?
require "rubygems"
k = Gem::StubSpecification
a = k.default_gemspec_stub("demo.gemspec","fixture","fixture/gems")
b = k.gemspec_stub("other.gemspec","other","other/gems")
[a,b].each { |s| p [s.base_dir, s.gems_dir, s.default_gem?] }
p [:default, a.build_extensions, a.missing_extensions?]
