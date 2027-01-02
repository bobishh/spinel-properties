# targets: Gem.binary_mode Gem.default_ext_dir_for Gem.default_sources Gem.dynamic_library_suffixes Gem.extension_api_version Gem.freebsd_platform? Gem.java_platform? Gem.marshal_version Gem.operating_system_defaults Gem.path_separator Gem.platform_defaults Gem.platforms Gem.plugin_suffix_pattern Gem.plugin_suffix_regexp Gem.ruby_api_version Gem.ruby_engine Gem.ruby_version Gem.rubygems_version Gem.solaris_platform? Gem.suffix_pattern Gem.suffix_regexp Gem.suffixes Gem.target_rbconfig Gem.win_platform? Gem::TargetRbConfig.for_running_ruby Gem::TargetRbConfig#[] Gem::TargetRbConfig#path
require "rubygems"
k = Gem
p [:basic, k.binary_mode, k.path_separator, k.marshal_version, k.default_ext_dir_for("fixture"), k.default_sources.size]
p [:suffix, k.suffixes.include?(".rb"), k.dynamic_library_suffixes.include?(".rb"), k.suffix_pattern.include?(".rb"), k.plugin_suffix_pattern.include?("_plugin")]
["a.rb","a_plugin.rb","a_plugin.txt"].each { |s| p [s, k.suffix_regexp.match?(s), k.plugin_suffix_regexp.match?(s)] }
p [:platform, k.freebsd_platform?, k.java_platform?, k.solaris_platform?, k.win_platform?, k.platforms.include?("ruby")]
p [:defaults, k.operating_system_defaults.class, k.platform_defaults.class, k.ruby_engine.class, k.ruby_version.class, k.rubygems_version.class]
c = Gem::TargetRbConfig.for_running_ruby
p [:config, c.path.nil?, c["fixture_missing"], k.target_rbconfig["ruby_version"] == c["ruby_version"], k.extension_api_version.start_with?(k.ruby_api_version)]
