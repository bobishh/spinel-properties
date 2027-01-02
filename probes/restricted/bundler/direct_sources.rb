# targets: Bundler::SourceList#add_path_source Bundler::Source::Path#root Bundler::Source::Path#root_path Bundler::Source::Path.from_lock Bundler::Source::Path#== Bundler::Source::Path#expanded_original_path Bundler::Source::Path#version Bundler::Source::Path#eql? Bundler::Source::Path#path Bundler::Source::Path#to_lock Bundler::Source::Path#identifier Bundler::Source::Path#specs Bundler::Source::Path#app_cache_dirname Bundler::Source::Path#local_specs Bundler::Source::Path#cache Bundler::Source#dependency_names Bundler::Source#can_lock? Bundler::Source#include? Bundler::Source#checksum_store Bundler::Source#spec_names Bundler::Source#unmet_deps Bundler::Source#add_dependency_names Bundler::Source#cached! Bundler::Source#local! Bundler::Source#local_only! Bundler::Source#prefer_local! Bundler::Source#remote! Bundler::Source::Metadata#== Bundler::Source::Metadata#eql? Bundler::Source::Metadata#specs Bundler::Source::Metadata#checksum_store Bundler::SourceList#global_path_source Bundler::SourceList#default_source Bundler::SourceList#aggregate_global_source? Bundler::Source::Rubygems#multiple_remotes? Bundler::SourceList#get Bundler::SourceList#all_sources Bundler::SourceList#git_sources Bundler::SourceList#plugin_sources Bundler::SourceList#rubygems_sources Bundler::SourceList#non_global_rubygems_sources Bundler::SourceList#non_default_explicit_sources Bundler::SourceList#lock_sources Bundler::SourceList#lock_other_sources Bundler::SourceList#lock_rubygems_sources Bundler::Source::Rubygems#identifier Bundler::Source::Rubygems#remotes Bundler::SourceList#replace_sources! Bundler::SourceMap#sources Bundler::SourceMap#dependencies Bundler::SourceMap#direct_requirements Bundler::SourceMap#all_requirements Bundler::SourceMap#pinned_spec_names Bundler::Source::Rubygems#== Bundler::SourceList#prefer_local! Bundler::Source::Rubygems#prefer_local! Bundler::SourceList#local_only! Bundler::SourceList#local! Bundler::Source::Rubygems#local! Bundler::SourceList#cached! Bundler::Source::Rubygems#cached! Bundler::SourceList#remote! Bundler::Source::Rubygems#remote! Bundler::SourceList#release_resolution_memory! Bundler::Source::Rubygems#release_resolution_memory! Bundler::Source::Rubygems.from_lock Bundler::Source::Rubygems#add_remote Bundler::Source::Rubygems#remotes= Bundler::Source::Rubygems#remote_cooldowns Bundler::Source::Rubygems#remote_cooldowns= Bundler::Source::Rubygems#to_lock Bundler::Source::Rubygems#can_lock? Bundler::Source::Rubygems#clear_cache Bundler::SourceList#add_git_source Bundler::Source::Git#load_spec_files
require "rubygems"
require "bundler"
require "bundler/definition"
File.write("Gemfile","")
spec = Gem::Specification.new("demo","1")
sources = Bundler::SourceList.new
path = sources.add_path_source("path"=>".")
locked = Bundler::Source::Path.from_lock("remote"=>".")
spec.source = path
p [path == locked,path.eql?(locked),path.path.to_s,path.root == path.root_path,path.expanded_original_path == path.root,path.version,path.to_lock,path.identifier.class]
p [path.specs.size,path.local_specs.size,path.app_cache_dirname == File.basename(Dir.pwd)]
Bundler.settings.temporary(cache_all: false) { p path.cache(spec) }
p [path.dependency_names,path.can_lock?(spec),path.include?(locked),path.checksum_store.class,path.spec_names,path.unmet_deps]
path.add_dependency_names(["demo"])
p path.dependency_names
path.cached!
path.local!
path.local_only!
path.prefer_local!
path.remote!
metadata = sources.metadata_source
p [metadata == metadata,metadata.eql?(metadata),metadata.specs.size,metadata.checksum_store.class]
p [sources.global_path_source,sources.default_source.class,sources.aggregate_global_source?,sources.get(path).class,sources.all_sources.size]
p [sources.non_default_explicit_sources.size,sources.non_global_rubygems_sources.size,sources.rubygems_sources.size,sources.plugin_sources.size,sources.git_sources.size]
p [sources.lock_sources.size,sources.lock_other_sources.size,sources.lock_rubygems_sources.size,sources.replace_sources!([])]
map = Bundler::SourceMap.new(sources,[Bundler::Dependency.new("demo",">= 1")],[spec])
p [map.sources.equal?(sources),map.dependencies.size,map.direct_requirements.keys,map.all_requirements.keys,map.pinned_spec_names]
sources.prefer_local!
sources.local_only!
sources.local!
sources.cached!
sources.remote!
sources.release_resolution_memory!
rg = Bundler::Source::Rubygems.from_lock("remote"=>[])
rg.add_remote("https://example.invalid/")
rg.remotes = rg.remotes.dup
rg.remote_cooldowns = rg.remote_cooldowns.dup
p [rg.multiple_remotes?,rg.identifier.class,rg.to_lock,rg == rg,rg.can_lock?(spec)]
rg.local!
rg.cached!
rg.prefer_local!
rg.remote!
rg.clear_cache
rg.release_resolution_memory!
git = sources.add_git_source("uri"=>"file:///fixture","revision"=>"sample")
begin
  git.load_spec_files # outcome=GitError
rescue Bundler::GitError => e
  p e.class
else
  raise "missing source accepted"
end
