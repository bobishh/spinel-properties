# targets: Bundler::Source::Git::GitProxy#full_version Bundler::Source::Git::GitProxy.full_version Bundler::Fetcher::GemRemoteFetcher#request Bundler::RubyGemsGemInstaller#spec Bundler::RubyGemsGemInstaller#gem_checksum Bundler::Source::Rubygems#cache Bundler::URINormalizer.normalize_suffix Bundler::URICredentialsFilter.credential_filtered_uri Bundler::Source::Git#local_override! Bundler::Source::Git#specs Bundler::Source::Git#load_spec_files Bundler::Source::Git::GitProxy#version Bundler::Source::Git::GitProxy.version Bundler::Thor::Runner#update Bundler::Thor::Runner#uninstall
ENV["BUNDLE_GEMFILE"] = File.expand_path("Gemfile")
ENV["BUNDLE_USER_HOME"] = File.expand_path("user")
ENV["BUNDLE_APP_CONFIG"] = File.expand_path(".bundle")
File.write("Gemfile","gem 'fixture', path: '.'")
require "rubygems"
require "bundler"
require "bundler/definition"
require "bundler/fetcher"
require "bundler/fetcher/gem_remote_fetcher"
require "bundler/rubygems_gem_installer"
require "bundler/source/git/git_proxy"
require "bundler/vendor/thor/lib/thor/runner"
Bundler.ui = Bundler::UI::Silent.new
# Stub RubyGems' transport at the last step before any connection is opened.
class Gem::Request
  def perform_request(request)
    [request.method,request.path,request["User-Agent"],request["X-Fixture"]]
  end
end
reader = Bundler::Fetcher::GemRemoteFetcher.new(:no_proxy)
reader.headers["User-Agent"] = "fixture"
p reader.request(Gem::URI("https://fixture.invalid/sample"),Gem::Net::HTTP::Get) { |req| req["X-Fixture"] = "local" } # outcome=test_double
spec = Gem::Specification.new("fixture","1.0")
package = Bundler::RubyGemsGemInstaller.for_spec(spec,install_dir: Dir.pwd)
p [package.spec.name,package.gem_checksum]
source = Bundler::Source::Rubygems.new
source.local_only!
Bundler.settings.set_command_option(:cache_all_platforms,false)
begin
  source.cache(spec) # outcome=BundlerGemNotFound
rescue Bundler::GemNotFound => e
  p e.message
end
def Bundler.git_present?
  false
end
proxy = Bundler::Source::Git::GitProxy
entry = Bundler::Source::Git.new("uri"=>"https://fixture.invalid/sample.git","revision"=>"0123456789abcdef"*2,"branch"=>"main")
raise if entry.allow_git_ops?
begin
  entry.local_override!(File.expand_path("missing")) # outcome=BundlerGitError
rescue Bundler::GitError => e
  p e.message.include?("does not exist")
end
begin
  entry.specs # outcome=BundlerGitError
rescue Bundler::GitError => e
  p e.message.include?("not yet checked out")
end
instance = proxy.new("missing",entry.uri)
begin
  instance.version # outcome=GitNotInstalledError
rescue Bundler::Source::Git::GitNotInstalledError => e
  p e.class.name
end
begin
  instance.full_version # outcome=GitNotInstalledError
rescue Bundler::Source::Git::GitNotInstalledError => e
  p e.class.name
end
begin
  proxy.version # outcome=GitNotInstalledError
rescue Bundler::Source::Git::GitNotInstalledError => e
  p e.class.name
end
begin
  proxy.full_version # outcome=GitNotInstalledError
rescue Bundler::Source::Git::GitNotInstalledError => e
  p e.class.name
end
runner = Bundler::Thor::Runner.new
begin
  runner.update("missing-fixture") # outcome=ThorError
rescue Bundler::Thor::Error => e
  p e.message
end
begin
  runner.uninstall("missing-fixture") # outcome=ThorError
rescue Bundler::Thor::Error => e
  p e.message
end
