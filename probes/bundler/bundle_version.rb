# targets: Bundler.bundler_major_version Bundler.current_ruby Bundler.gem_version Bundler.feature_flag Bundler.verbose_version Bundler.simulated_version Bundler.settings Bundler.ruby_scope Bundler.preferred_gemfile_name Bundler.frozen_bundle? Bundler.system_bindir Bundler.self_manager Bundler.clear_gemspec_cache Bundler.reset_paths!
require "bundler"
b = Bundler
settings = {simulate_version: "4.0.1", deployment: true, init_gems_rb: true, system_bindir: "fixture/bin"}
b.instance_variable_set(:@settings,settings)
p [:version, b.bundler_major_version == b.gem_version.segments.first, b.verbose_version.include?(b.simulated_version), b.feature_flag.class]
p [:ruby, b.current_ruby.class, b.ruby_scope.include?("/"), b.self_manager.class, b.settings.equal?(settings)]
p [:before, b.frozen_bundle?, b.preferred_gemfile_name, b.system_bindir]
settings[:frozen] = false
settings[:init_gems_rb] = false
p [:after, b.frozen_bundle?, b.preferred_gemfile_name, b.clear_gemspec_cache.empty?]
b.reset_paths!
p [:cleared, b.instance_variable_get(:@settings).nil?]
