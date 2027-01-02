# targets: Bundler::RubygemsIntegration#gem_bindir Bundler::RubygemsIntegration#gem_cache Bundler::RubygemsIntegration#gem_dir Bundler::RubygemsIntegration#gem_path Bundler::RubygemsIntegration#loaded_gem_paths Bundler::RubygemsIntegration#user_home Bundler::RubygemsIntegration#read_binary Bundler::RubygemsIntegration#spec_cache_dirs Bundler::RubygemsIntegration#clear_paths Bundler::RubygemsIntegration#reset Bundler.configure_gem_home_and_path Gem.bin_path Bundler::RubygemsIntegration#bin_path Bundler::RubygemsIntegration#mark_loaded
ENV.replace("HOME" => Dir.pwd, "GEM_HOME" => "local", "GEM_PATH" => "extra", "GEM_SPEC_CACHE" => "index")
require "bundler"
require "pathname"
Dir.mkdir("index")
Dir.mkdir("extra")
Dir.mkdir("extra/specifications")
File.binwrite("data", "\0abc")
Gem.instance_variable_set(:@default_dir, "defaults")
integration = Bundler.rubygems
integration.clear_paths
p [:home, integration.user_home == Dir.pwd, integration.gem_dir, integration.gem_bindir]
p [:paths, integration.gem_path.map { |d| d.delete_prefix(Dir.pwd + "/") }]
p [:caches, integration.gem_cache.map { |d| d.delete_prefix(Dir.pwd + "/") }, integration.spec_cache_dirs.map { |d| d.delete_prefix(Dir.pwd + "/") }]
p [:bytes, integration.read_binary("data").bytes]
integration.reset
Bundler.instance_variable_set(:@configured_bundle_path, Struct.new(:use_system_gems?).new(false))
Bundler.configure_gem_home_and_path("owned")
p [:configured, integration.gem_dir, integration.gem_path]
sample = Gem::Specification.new("sample", "1")
sample.full_gem_path = File.expand_path("owned/sample")
Gem.instance_variable_set(:@loaded_specs, {})
sample.executables = ["sample"]
integration.mark_loaded(sample)
p [:binaries, Gem.bin_path("sample", "sample").delete_prefix(Dir.pwd), integration.bin_path("sample", "sample", "= 1").delete_prefix(Dir.pwd)]
p [:loaded, integration.loaded_gem_paths.map { |d| d.delete_prefix(Dir.pwd + "/") }]
