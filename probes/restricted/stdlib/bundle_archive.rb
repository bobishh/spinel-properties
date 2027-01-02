# targets: Bundler::RubygemsIntegration#build Bundler::RubygemsIntegration#build_gem Bundler::RubygemsIntegration#download_gem Bundler::RubygemsIntegration#security_policies Bundler::RubygemsIntegration#spec_from_gem
require "bundler"
require "tmpdir"
require "rubygems/user_interaction"
Dir.mktmpdir do |root|
  Dir.chdir(root) do
    ENV["BUNDLE_GEMFILE"] = File.join(root, "Gemfile")
    File.write("Gemfile", "")
    File.write("demo.rb", "")
    spec = Gem::Specification.new do |s|
      s.name = "probe-fixture"
      s.version = "1.0"
      s.summary = "Local example"
      s.authors = ["Sample"]
      s.license = "MIT"
      s.homepage = "https://fixture.invalid/"
      s.files = ["demo.rb"]
    end
    gems = Bundler.rubygems
    p gems.security_policies.keys.sort
    Gem::DefaultUserInteraction.use_ui(Gem::SilentUI.new) do
      archive = gems.build_gem(root, spec)
      p [archive, gems.spec_from_gem(archive).full_name]
      p gems.build(spec)
      p gems.download_gem(spec, "file:///fixture", root, nil)
    end
  end
end
