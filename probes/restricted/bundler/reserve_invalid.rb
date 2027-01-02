# targets: Bundler::Source::Git::GitProxy#checkout Bundler::Source::Git::GitProxy#copy_to Bundler::GemHelper#build_gem Bundler::GemHelper#install_gem Bundler::Plugin::Installer#install_definition Bundler::Standalone#generate Bundler::Plugin::API::Source#cache
require "rubygems"
require "bundler"
require "bundler/gem_helper"
require "bundler/plugin"
require "bundler/installer"
File.write("Gemfile", "")
Bundler.ui = Bundler::UI::Silent.new
ENV["PATH"] = ""
raise if Bundler.git_present?
proxy = Bundler::Source::Git::GitProxy.new(Pathname.new("."), "file:///fixture")
begin
  proxy.checkout # outcome=GitNotInstalledError
rescue Bundler::Source::Git::GitNotInstalledError => e
  p e.class
else
  raise "missing git accepted"
end
begin
  proxy.copy_to(Pathname.new("absent/subdir")) # outcome=GitNotInstalledError
rescue Bundler::Source::Git::GitNotInstalledError => e
  p e.class
else
  raise "missing git accepted"
end
File.write("widget.gemspec", 'Gem::Specification.new("widget", "1")')
helper = Bundler::GemHelper.new
ENV["GEM_COMMAND"] = "'"
begin
  helper.build_gem # outcome=ArgumentError
rescue ArgumentError => e
  raise unless e.message.include?("Unmatched")
  p e.class
else
  raise "unterminated quote accepted"
end
begin
  helper.install_gem("widget.gem", true) # outcome=ArgumentError
rescue ArgumentError => e
  raise unless e.message.include?("Unmatched")
  p e.class
else
  raise "unterminated quote accepted"
end
class EmptyDefinition
  def remotely! = nil
  def specs = []
  def specs_for(groups) = []
end
p Bundler::Plugin::Installer.new.install_definition(EmptyDefinition.new) # outcome=test_double
Bundler.settings.temporary(path: "empty-output") do
  raise unless Bundler.root == Pathname.pwd
  Bundler::Standalone.new([], EmptyDefinition.new).generate # outcome=test_double
  p File.read("empty-output/bundler/setup.rb").include?("rbconfig")
end
require "bundler/plugin/api"
require "bundler/plugin/api/source"
fixture = Class.new { include Bundler::Plugin::API::Source }.new("uri" => "invalid uri")
begin
  fixture.cache(nil, Pathname.pwd) # outcome=InvalidURIError
rescue Gem::URI::InvalidURIError => e
  p e.class
else
  raise "invalid cache identifier accepted"
end
