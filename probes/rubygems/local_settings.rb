# targets: Gem.configuration Gem.configuration= Gem.install_extension_in_lib Gem.ui Gem.host Gem.host= Gem.sources Gem.sources= Gem::Source#cache_dir Gem.gemdeps Gem.use_gemdeps
require "rubygems"
ENV.replace("HOME" => Dir.pwd, "GEM_HOME" => "local", "GEM_PATH" => "local", "GEM_SPEC_CACHE" => "cache")
require "rubygems/user_interaction"
Gem.clear_paths
settings = Struct.new(:install_extension_in_lib, :sources).new(false, ["https://example.invalid/"])
Gem.configuration = settings
p [:settings, Gem.configuration.equal?(settings), Gem.install_extension_in_lib]
Gem::DefaultUserInteraction.ui = Object.new
p [:ui, Gem.ui.equal?(Gem::DefaultUserInteraction.ui)]
Gem.host = "https://example.invalid"
p [:host, Gem.host]
Gem.sources = ["https://one.invalid/", "https://one.invalid/"]
p [:unique, Gem.sources.to_a]
Gem.sources = nil
p [:configured, Gem.sources.to_a]
source = Gem::Source.new("https://example.invalid/data/latest")
p [:index, source.cache_dir(source.uri)]
p [:dependencies, Gem.use_gemdeps, Gem.gemdeps]
