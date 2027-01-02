# targets: Bundler::Plugin::Index#global_index_file Bundler::Plugin::Index#local_index_file Bundler::Plugin::Index#command_plugin Bundler::Plugin::Index#installed_plugins Bundler::Plugin::Events.defined_event? Bundler::Plugin::Index#hook_plugins Bundler::Plugin::Index#register_plugin Bundler::Plugin::Index#index_file Bundler::Plugin::Index#commands Bundler::Plugin::Index#installed? Bundler::Plugin::Index#installed_in_plugin_root? Bundler::Plugin::Index#plugin_path Bundler::Plugin::Index#load_paths Bundler::Plugin::Index#plugin_commands Bundler::Plugin::Index#source? Bundler::Plugin::Index#source_plugin Bundler::Plugin::Index#up_to_date? Bundler::Plugin::Index#unregister_plugin Bundler::Plugin::DSL#plugin Bundler::Plugin::DSL#_gem Bundler::Plugin::DSL#source Bundler::Plugin::DSL#method_missing Bundler::Plugin::DSL#inferred_plugins Bundler::Plugin::SourceList#add_path_source Bundler::Plugin::Installer::Path#root Bundler::Plugin::SourceList#add_rubygems_source Bundler::Plugin::SourceList#all_sources Bundler::Plugin::Installer::Path#eql? Bundler::Plugin::Installer::Path#== Bundler::Plugin::API::Source#dependency_names= Bundler::Plugin::API::Source#local! Bundler::Plugin::API::Source#== Bundler::Plugin::API::Source#uri Bundler::Plugin::API::Source#eql? Bundler::Plugin::API::Source#hash Bundler::Plugin::API::Source#include? Bundler::Plugin::API::Source#options Bundler::Plugin::API::Source#identifier Bundler::Plugin::API::Source#uri_hash Bundler::Plugin::API::Source#to_s Bundler::Plugin::API::Source#to_lock Bundler::Plugin::API::Source#options_to_lock Bundler::Plugin::API::Source#app_cache_dirname Bundler::Plugin::API::Source#app_cache_path Bundler::Plugin::API::Source#gem_install_dir Bundler::Plugin::API::Source#install_path Bundler::Plugin::API::Source#installed? Bundler::Plugin::API::Source#root Bundler::Plugin::API::Source#dependency_names Bundler::Plugin::API::Source#checksum_store Bundler::Plugin::API::Source#can_lock? Bundler::Plugin::API::Source#specs Bundler::Plugin::API::Source#fetch_gemspec_files Bundler::Plugin::API::Source#spec_names Bundler::Plugin::API::Source#unmet_deps Bundler::Plugin::API::Source#cached! Bundler::Plugin::API::Source#remote! Bundler::Plugin::API::Source#double_check_for Bundler::Plugin::API::Source#unlock! Bundler::Plugin::API::Source#add_dependency_names Bundler::Plugin::UnloadedSource#== Bundler::Plugin::UnloadedSource#eql? Bundler::Plugin::UnloadedSource#hash
require "rubygems"
require "bundler"
require "bundler/vendored_uri"
require "bundler/definition"
require "bundler/plugin"
require "bundler/plugin/api"
require "bundler/plugin/api/source"
require "bundler/plugin/unloaded_source"
require "bundler/plugin/index"
require "bundler/plugin/events"
require "bundler/plugin/dsl"
require "bundler/plugin/source_list"
File.write("Gemfile","plugin 'sample'")
plugin = Bundler::Plugin
index = plugin::Index.new
spec = Gem::Specification.new("sample","1.0")
spec.full_gem_path = File.expand_path("sample")
index.register_plugin("sample",spec.full_gem_path,["lib"],["check-demo"],["fixture"],["before-require"])
p [index.commands,index.command_plugin("check-demo"),index.hook_plugins("before-require"),index.index_file.basename.to_s,index.local_index_file == index.index_file,index.global_index_file != index.index_file]
p [!!index.installed?("sample"),index.installed_in_plugin_root?("sample"),index.installed_plugins,index.plugin_path("sample").basename.to_s,index.load_paths("sample"),index.plugin_commands("sample"),index.source?("fixture"),index.source_plugin("fixture"),index.up_to_date?(spec)]
index.unregister_plugin("sample")
p [index.installed_plugins,plugin::Events.defined_event?("before-require")]
dsl = plugin::DSL.new
dsl.plugin("sample",">= 1")
dsl.source("file:///fixtures",type: "demo")
dsl.gem("ordinary")
p [dsl.dependencies.map(&:name),dsl.inferred_plugins]
sources = plugin::SourceList.new
a = sources.add_path_source("path"=>".")
b = sources.add_path_source("path"=>"lib")
sources.add_rubygems_source("remotes"=>[])
p [sources.all_sources.size,a.eql?(b),a == b,a.root == Bundler.root]
class FixtureSource
  include Bundler::Plugin::API::Source
end
opts = {"uri"=>"file:///fixtures","type"=>"demo"}
s = FixtureSource.new(opts)
s2 = FixtureSource.new(opts)
spec.source = s
s.dependency_names = ["base"]
s.local!
p [s == s2,s.eql?(s2),s.hash == s2.hash,s.include?(s2),s.options,s.name,s.identifier,s.uri,s.uri_hash.size,s.to_s,s.to_lock,s.options_to_lock]
p [s.app_cache_dirname,s.app_cache_path.basename.to_s,s.gem_install_dir == Bundler.install_path,s.install_path.basename.to_s,s.installed?,s.root == Bundler.root,s.dependency_names,s.checksum_store.class.name,s.can_lock?(spec),s.specs.size,s.spec_names,s.unmet_deps,s.fetch_gemspec_files]
s.cached!
s.remote!
s.double_check_for(["base"])
s.unlock!
p [s.add_dependency_names(["other"]),s.dependency_names]
u = plugin::UnloadedSource.new(opts)
v = plugin::UnloadedSource.new(opts.merge("type"=>"other"))
p [u == v,u.eql?(v),u.hash.class.name]
