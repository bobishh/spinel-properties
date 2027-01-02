# targets: Bundler::RubygemsIntegration#build_args Bundler::RubygemsIntegration#build_args= Bundler::RubygemsIntegration#loaded_specs
require "bundler"
r = Bundler.rubygems
previous = r.build_args
begin
  r.build_args = ["--fixture"]
  p [:args,r.build_args,r.loaded_specs("fixture_missing").nil?]
  r.build_args = []
  p [:empty,r.build_args]
ensure
  r.build_args = previous
end
