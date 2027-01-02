# targets: Gem::Specification.dirs Gem::Specification.dirs= Gem::Specification.reset Gem::Specification.stubs_for_pattern Gem::SpecificationRecord#stubs_for_pattern Gem::Specification.default_stubs Gem.refresh Gem::MissingSpecError#message Gem::MissingSpecVersionError#specs Bundler::RubygemsIntegration#default_specs Bundler::RubygemsIntegration#default_stubs Gem.find_files Gem.find_latest_files
ENV.replace("HOME" => Dir.pwd, "GEM_HOME" => "owned", "GEM_PATH" => "owned", "GEM_SPEC_CACHE" => "cache")
require "bundler"
Gem.clear_paths
Gem.instance_variable_set(:@default_dir, "defaults")
Gem.instance_variable_set(:@default_specifications_dir, "defaults/specifications")
k = Gem::Specification
k.dirs = ["sample", "other"]
p [:explicit, k.dirs]
k.reset
p [:reset, k.dirs, k.default_stubs]
Gem.refresh
record = Gem::SpecificationRecord.from_path("sample")
p [:missing, record.stubs_for_pattern("item-*.gemspec"), k.stubs_for_pattern("item-*.gemspec")]
p [:empty, Gem.find_files("fixture", false), Gem.find_latest_files("fixture", false)]
p [:bundler, Bundler.rubygems.default_stubs, Bundler.rubygems.default_specs]
spec = k.new("item", "1")
error = Gem::MissingSpecVersionError.new("item", Gem::Requirement.new(">= 2"), [spec])
p [:version, error.specs.map(&:full_name), error.message.include?("item-1")]
missing = Gem::MissingSpecError.new("other", Gem::Requirement.default)
p [:none, missing.message.include?("0 total gem(s)"), missing.message.include?("GEM_PATH=owned")]
