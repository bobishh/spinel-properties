# targets: Gem::BundlerVersionFinder.bundler_version Gem::BundlerVersionFinder.prioritize!
ENV.replace("HOME" => Dir.pwd, "BUNDLE_GEMFILE" => "Gemfile", "BUNDLE_VERSION" => "lockfile")
require "rubygems"
require "rubygems/bundler_version_finder"
File.write("Gemfile", "# sample\n")
File.write("Gemfile.lock", "DEPENDENCIES\n\nBUNDLED WITH\n   2.4.5\n")
finder = Gem::BundlerVersionFinder
specs = %w[2.3.0 2.4.5 3.0.0].map { |v| Gem::Specification.new("bundler", v) }
finder.prioritize!(specs)
p [:locked, finder.bundler_version.to_s, specs.map { |s| s.version.to_s }]
ENV["BUNDLER_VERSION"] = "3.0.0"
finder.prioritize!(specs)
p [:override, finder.bundler_version.to_s, specs.first.version.to_s]
ENV["BUNDLE_VERSION"] = "system"
p [:system, finder.bundler_version, finder.prioritize!(specs)]
