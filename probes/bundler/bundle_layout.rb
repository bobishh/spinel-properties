# targets: Bundler.app_config_path Bundler.default_bundle_dir Bundler.default_gemfile Bundler.default_lockfile Bundler.read_file Bundler.user_bundle_path Bundler.user_cache Bundler.user_home Bundler::Plugin.global_root Bundler::Plugin.local_root Bundler::Plugin.installed? Bundler.mkdir_p Bundler.create_bundle_path Bundler.rm_rf Bundler.tmp Bundler::Plugin::API#tmp
home = File.expand_path("home")
ENV.replace("HOME" => home, "TMPDIR" => Dir.pwd, "BUNDLE_GEMFILE" => File.expand_path("Gemfile"))
require "bundler"
require "pathname"
require "tmpdir"
Dir.mkdir(home)
Dir.mkdir("home/.bundle")
Dir.mkdir(".bundle")
File.write("Gemfile", "# sample\n")
Gem.instance_variable_set(:@user_home, home)
p [:home, Bundler.user_home.to_s == home, Bundler.user_bundle_path.to_s.delete_prefix(home), Bundler.user_cache.to_s.delete_prefix(home)]
p [:files, Bundler.default_gemfile.basename.to_s, Bundler.default_lockfile.basename.to_s, Bundler.read_file("Gemfile")]
p [:app, Bundler.default_bundle_dir.to_s == File.expand_path(".bundle"), Bundler.app_config_path.basename.to_s]
ENV["BUNDLE_APP_CONFIG"] = "local"
ENV["BUNDLE_USER_CACHE"] = "user-cache"
p [:override, Bundler.app_config_path.basename.to_s, Bundler.user_cache.to_s]
p [:plugins, Bundler::Plugin.global_root.to_s.delete_prefix(home), Bundler::Plugin.local_root.to_s.delete_prefix(Dir.pwd), Bundler::Plugin.installed?("sample")]
begin
  Bundler.user_bundle_path("unsupported")
rescue Bundler::BundlerError => e
  p [:unknown, e.class]
end
Bundler.mkdir_p("local/items")
Bundler.instance_variable_set(:@bundle_path, Pathname.new("local/bundle"))
Bundler.create_bundle_path
p [:created, File.directory?("local/items"), Bundler.bundle_path.to_s == File.expand_path("local/bundle")]
raise "unexpected temp path" unless Dir.tmpdir == Dir.pwd
one = Bundler.tmp("sample")
two = Bundler::Plugin::API.new.tmp("example")
p [:tmp, one.directory?, two.directory?, one.parent == two.parent, one != two]
Bundler.rm_rf(one)
p [:removed, one.exist?, two.exist?]
