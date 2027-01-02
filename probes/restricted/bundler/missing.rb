# targets: Bundler::CLI::Doctor::Diagnose#lookup_with_fiddle
require "bundler"
require "bundler/cli"
require "bundler/cli/doctor/diagnose"
require "fiddle"
path=File.expand_path("absent.dylib")
raise if File.exist?(path)
p Bundler::CLI::Doctor::Diagnose.allocate.lookup_with_fiddle(path)
