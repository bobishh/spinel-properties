# targets: Bundler::Installer#run Bundler::Installer.install Bundler::RubyGemsGemInstaller#build_extensions Bundler::RubyGemsGemInstaller#generate_plugins
require "rubygems"
require "bundler"
require "bundler/installer"
require "bundler/rubygems_gem_installer"
File.write("Gemfile", "")
Bundler.ui = Bundler::UI::Silent.new
Bundler.settings.temporary(frozen: true, path: "scratch", plugins: false) do
  raise unless Bundler.frozen_bundle? && !Bundler.default_lockfile.exist?
  raise unless Bundler.bundle_path.to_s.start_with?(File.expand_path("scratch/") + "/")
  definition = Bundler.definition
  begin
    Bundler::Installer.new(Bundler.root, definition).run({}) # outcome=ProductionError
  rescue Bundler::ProductionError => e
    p e.message
  else
    raise "missing lockfile accepted"
  end
  begin
    Bundler::Installer.install(Bundler.root, definition) # outcome=ProductionError
  rescue Bundler::ProductionError => e
    p e.message
  else
    raise "missing lockfile accepted"
  end
end
spec = Gem::Specification.new("empty", "1")
spec.full_gem_path = Dir.pwd
spec.extension_dir = File.expand_path("empty-extensions")
raise if ENV["MAKEFLAGS"] || spec.extensions.any? || spec.plugins.any?
package = Bundler::RubyGemsGemInstaller.for_spec(spec, install_dir: Dir.pwd)
raise unless package.instance_variable_get(:@plugins_dir) == File.expand_path("plugins")
Bundler.settings.temporary(jobs: 1) do
  p package.build_extensions
  p package.generate_plugins
end
p [Dir.children("empty-extensions"), Dir.children("plugins")]
