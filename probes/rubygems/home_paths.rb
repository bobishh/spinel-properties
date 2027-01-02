# targets: Gem.bindir Gem.cache_home Gem.config_file Gem.config_home Gem.data_home Gem.default_bindir Gem.default_dir Gem.default_path Gem.default_rubygems_dirs Gem.default_spec_cache_dir Gem.default_specifications_dir Gem.default_user_install Gem.dir Gem.find_config_file Gem.path Gem.paths Gem.paths= Gem.plugindir Gem.spec_cache_dir Gem.state_file Gem.state_home Gem.user_dir Gem.user_home Gem.vendor_dir Gem.use_paths Gem.clear_paths Gem.source_date_epoch Gem.source_date_epoch_string Gem.ruby
require "rubygems"
home = File.expand_path("home")
Dir.mkdir(home)
Dir.mkdir("vendor")
ENV.replace("HOME" => home, "GEM_HOME" => "local", "GEM_PATH" => "extra",
            "GEM_SPEC_CACHE" => "specs", "GEM_VENDOR" => "vendor", "SOURCE_DATE_EPOCH" => " 1000000000 ")
%w[config data state cache].each do |part|
  path = File.join(home, part)
  Dir.mkdir(path)
  ENV["XDG_#{part.upcase}_HOME"] = path
end

# Supply a local installation layout for RubyGems' default path calculations.
module Gem
  module RbConfig
    CONFIG = {"bindir" => "fixture/bin", "ruby_version" => "4.0.0", "rubylibprefix" => "fixture/lib"}
    def self.ruby
      "fixture/bin/ruby"
    end
  end
end
%w[default_dir default_specifications_dir config_file config_home cache_home data_home state_home state_file ruby].each do |field|
  Gem.instance_variable_set("@#{field}", nil)
end
Gem.clear_paths
raise "unexpected home" unless Gem.user_home == home
p [:xdg, Gem.config_home, Gem.cache_home, Gem.data_home, Gem.state_home, Gem.state_file].map { |v| v.to_s.delete_prefix(home + "/") }
p [:files, Gem.config_file.delete_prefix(home), Gem.find_config_file == Gem.config_file]
p [:fallback, Gem.user_dir.delete_prefix(home), Gem.default_spec_cache_dir.delete_prefix(home)]
Dir.mkdir(File.join(home, ".gem"))
Dir.mkdir(File.join(home, ".gem", "specs"))
File.write(File.join(home, ".gemrc"), "")
p [:local, Gem.user_dir.delete_prefix(home), Gem.default_spec_cache_dir.delete_prefix(home), Gem.find_config_file.delete_prefix(home)]
p [:defaults, Gem.default_dir, Gem.default_bindir, Gem.default_specifications_dir, Gem.default_rubygems_dirs, Gem.ruby]
p [:search, Gem.vendor_dir, Gem.default_path.map { |v| v.delete_prefix(home) }, Gem.default_user_install]
p [:initial, Gem.paths.home, Gem.dir, Gem.path, Gem.plugindir, Gem.spec_cache_dir, Gem.bindir, Gem.bindir(Gem.default_dir)]
Gem.paths = {"GEM_HOME" => "other", "GEM_PATH" => "first:first:second"}
p [:updated, Gem.dir, Gem.path]
Gem.use_paths("new", "one", "two")
p [:explicit, Gem.dir, Gem.path]
p [:time, Gem.source_date_epoch_string, Gem.source_date_epoch.to_i, Gem.source_date_epoch.utc?]
