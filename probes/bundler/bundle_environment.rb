# targets: Bundler.clean_env Bundler.original_env Bundler.unbundle_env! Bundler.unbundled_env Bundler.with_clean_env Bundler.with_original_env Bundler.with_unbundled_env Bundler::EnvironmentPreserver#replace_with_backup Bundler::EnvironmentPreserver.from_env
ENV.replace("HOME" => Dir.pwd, "GEM_HOME" => "first", "BUNDLE_GEMFILE" => "Gemfile", "BUNDLE_JOBS" => "2")
require "bundler"
preserver = Bundler::EnvironmentPreserver.from_env
ENV["GEM_HOME"] = "second"
preserver.replace_with_backup
p [:backup, ENV["GEM_HOME"], ENV["BUNDLER_ORIG_GEM_HOME"]]
ENV["GEM_HOME"] = "third"
p [:original, Bundler.original_env.values_at("GEM_HOME", "BUNDLE_JOBS")]
p [:unbundled, Bundler.unbundled_env.values_at("GEM_HOME", "BUNDLE_JOBS")]
Bundler.with_original_env { p [:restored, ENV["GEM_HOME"], ENV["BUNDLE_JOBS"]] }
Bundler.with_unbundled_env { p [:without, ENV["GEM_HOME"], ENV["BUNDLE_JOBS"]] }
p [:after, ENV["GEM_HOME"], ENV["BUNDLE_JOBS"]]
begin
  Bundler.clean_env
rescue Bundler::RemovedError => e
  p [:removed, e.class]
end
begin
  Bundler.with_clean_env { raise "unexpected yield" }
rescue Bundler::RemovedError => e
  p [:removed_block, e.class]
end
Bundler.unbundle_env!
p [:cleared, ENV["GEM_HOME"], ENV["BUNDLE_JOBS"]]
