# targets: Bundler.bundle_path Bundler.configured_bundle_path Bundler.root Bundler.home Bundler.install_path Bundler.specs_path Bundler.app_cache Bundler.use_system_gems? Bundler.reset_settings_and_root!
require "bundler"
require "pathname"
b = Bundler
root = Pathname.new("fixture")
config = Struct.new(:path,:use_system_gems?).new("owned",false)
settings = Struct.new(:app_cache_path).new("cache")
b.instance_variable_set(:@root,root)
b.instance_variable_set(:@settings,settings)
b.instance_variable_set(:@configured_bundle_path,config)
p [:base,b.root.to_s,b.configured_bundle_path.equal?(config),b.use_system_gems?,b.bundle_path.basename.to_s]
p [:inside,b.home.basename.to_s,b.install_path.basename.to_s,b.specs_path.basename.to_s]
p [:cache,b.app_cache.to_s,b.app_cache("other").to_s]
b.reset_settings_and_root!
p [:reset, b.instance_variable_get(:@settings), b.instance_variable_get(:@root)]
