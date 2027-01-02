# targets: Bundler.rubygems Bundler::RubygemsIntegration#inflate Bundler::RubygemsIntegration#ruby_engine Bundler::RubygemsIntegration#ext_lock Bundler::RubygemsIntegration#marshal_spec_dir Bundler::RubygemsIntegration#path Bundler::RubygemsIntegration#path_separator Bundler::RubygemsIntegration#post_reset_hooks Bundler::RubygemsIntegration#provides? Bundler::RubygemsIntegration#security_policy_keys Bundler::RubygemsIntegration#suffix_pattern Bundler::RubygemsIntegration#version Bundler::RubygemsIntegration#stub_set_spec
require "bundler"
r = Bundler.rubygems
p [:version, r.version == Gem.rubygems_version, r.provides?(">= 0"), r.provides?("> 999"), r.ruby_engine.class]
p [:paths, r.path(:fixture), r.path_separator, r.marshal_spec_dir, r.suffix_pattern.include?(".rb")]
p [:hooks, r.ext_lock.equal?(r.ext_lock), r.post_reset_hooks.equal?(Gem.post_reset_hooks), r.security_policy_keys]
s = Gem::StubSpecification.gemspec_stub("demo.gemspec","fixture","fixture/gems")
spec = Gem::Specification.new("fixture","1")
r.stub_set_spec(s,spec)
p [:stub, s.spec.equal?(spec), r.inflate(Gem.deflate("abc"))]
