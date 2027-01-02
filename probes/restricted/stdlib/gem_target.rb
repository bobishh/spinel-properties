# targets: Bundler::RubygemsIntegration#set_target_rbconfig Gem.set_target_rbconfig Gem::TargetRbConfig.from_path
require "bundler"
require "tmpdir"
Dir.mktmpdir do |dir|
  path = File.join(dir, "rbconfig.rb")
  File.write(path, 'module RbConfig; CONFIG = {"arch" => "x86_64-linux", "DLEXT" => "so"}; end')
  p Gem::TargetRbConfig.from_path(path)["arch"]
  p Gem.set_target_rbconfig(path)["DLEXT"]
  target = Bundler.rubygems.set_target_rbconfig(path)
  p [target.path == path, target["DLEXT"], target["arch"], Gem::Platform.local.to_s]
end
