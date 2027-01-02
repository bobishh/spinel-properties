# targets: Bundler::Source::Metadata#install Bundler::Source#download Bundler::GemInstaller#download Bundler::GemInstaller#install_from_spec Bundler::ParallelInstaller#call Bundler::ParallelInstaller.call Bundler::Installer#generate_bundler_executable_stubs Bundler::Installer#generate_standalone_bundler_executable_stubs Bundler::Source::Rubygems#download Bundler::Source::Rubygems#install Bundler::Source::Git#install Bundler::Source::Git#cache Bundler::Source::Git#migrate_cache Bundler::Plugin::API::Source#download Bundler::Plugin::API::Source#install Bundler::Plugin::Installer#install Bundler::Plugin::Installer::Git#generate_bin Bundler::Plugin::Installer::Path#generate_bin Bundler::RubyGemsGemInstaller#ensure_writable_dir Bundler::RubyGemsGemInstaller#check_executable_overwrite Bundler::RubyGemsGemInstaller#build_jobs Bundler::Settings#credentials_for Bundler::RubyGemsGemInstaller#install Bundler::Source::Path#install Bundler::Source::Path::Installer#post_install Bundler::Plugin::API::Source#post_install Bundler::Source::Git#current_branch Bundler::Source::Git::GitProxy#current_branch
require "rubygems"
require "bundler"
require "bundler/installer"
require "bundler/rubygems_gem_installer"
require "bundler/plugin"
require "bundler/plugin/api"
require "bundler/plugin/api/source"
require "bundler/vendored_uri"
File.write("Gemfile", "")
Bundler.ui = Bundler::UI::Silent.new
spec = Gem::Specification.new("widget", "1")
spec.full_gem_path = Dir.pwd
spec.source = Bundler::Source::Metadata.new
installer = Bundler::Installer.new(Bundler.root, Bundler.definition)
p spec.source.install(spec)
p spec.source.download(spec)
job = Bundler::GemInstaller.new(spec, installer)
p [job.download, job.install_from_spec]
parallel = Bundler::ParallelInstaller
p parallel.new(installer, [], 1, false, false).call
p parallel.call(installer, [spec], 1, false, false, skip: [spec.name]).map(&:state)
p installer.generate_bundler_executable_stubs(Gem::Specification.new("bundler","1"))
begin
  installer.generate_standalone_bundler_executable_stubs(spec) # outcome=RuntimeError
rescue RuntimeError => e
  raise unless e.message.include?("explicit path")
  p e.message
else
  raise "missing path accepted"
end
source = Bundler::Source::Rubygems.new
source.instance_variable_set(:@installed_specs, Bundler::Index.build { |index| index << spec })
raise if spec.installation_missing?
p [source.download(spec), source.install(spec)]
git = Bundler::Source::Git.new("uri" => "file:///fixture")
Bundler.settings.temporary(no_install: true, cache_all: false) do
  p [git.install(spec), git.cache(spec), git.migrate_cache]
end
plugins = Bundler::Plugin
plugin = Class.new { include Bundler::Plugin::API::Source }.new("uri" => "file:///fixture", "type" => "example")
p plugin.download(spec, {})
begin
  plugin.install(spec, {}) # outcome=MalformattedPlugin
rescue Bundler::Plugin::MalformattedPlugin => e
  p e.message
else
  raise "missing implementation accepted"
end
loader = plugins::Installer.new
begin
  loader.install(["example"], path: ".", source: ".") # outcome=InvalidOption
rescue Bundler::InvalidOption => e
  p e.message
else
  raise "conflicting sources accepted"
end
p plugins::Installer::Git.new("uri" => "file:///fixture").generate_bin(spec)
p plugins::Installer::Path.new("path" => ".").generate_bin(spec)
package = Bundler::RubyGemsGemInstaller.for_spec(spec, install_dir: Dir.pwd)
p package.ensure_writable_dir(Dir.pwd).nil?
p package.check_executable_overwrite("fixture")
package.instance_variable_set(:@jobserver_tokens, +"")
Bundler.settings.temporary(jobs: 2) { p package.build_jobs }
p Bundler.settings.credentials_for(Gem::URI.parse("https://absent.invalid")).nil?
invalid = Gem::Specification.new("bad example", "1")
raise if Gem::Specification::VALID_NAME_PATTERN.match?(invalid.name)
begin
  Bundler::RubyGemsGemInstaller.for_spec(invalid, install_dir: Dir.pwd).install # outcome=GemInstallError
rescue Gem::InstallError => e
  raise unless e.message.include?("invalid name")
  p e.class
else
  raise "invalid name accepted"
end
raise unless spec.extensions.empty? && spec.executables.empty?
raise unless Gem.pre_install_hooks.empty? && Gem.post_install_hooks.empty?
path = Bundler::Source::Path.new("path" => ".")
p path.install(spec)
p Bundler::Source::Path::Installer.new(spec, disable_extensions: true).post_install
p plugin.post_install(spec, true)
proxy = Bundler::Source::Git::GitProxy.new(Pathname.new("."), "file:///fixture")
proxy.instance_variable_set(:@current_branch, "sample")
git.instance_variable_set(:@git_proxy, proxy)
p [git.current_branch, proxy.current_branch]
