# targets: Bundler::Dsl#eval_gemfile Bundler::Dsl#gem Bundler::SourceList#global_rubygems_source Bundler::SourceList#metadata_source Bundler::Source::Rubygems#local_only! Bundler::Dsl#gemspecs Bundler::Dsl#dependencies Bundler::Source::Rubygems#caches Bundler::Plugin::API::Source#name Bundler::Dsl#gemspec Bundler::Dsl#plugin Bundler::Dsl#env Bundler::Dsl#platform Bundler::Dsl#dependencies= Bundler::Dsl#method_missing Bundler::Dsl::DSLError#backtrace Bundler::Dsl::DSLError#contents Bundler::Dsl::DSLError#description Bundler::Dsl::DSLError#dsl_path Bundler::Dsl::DSLError#status_code Bundler::Dsl::DSLError#to_s Bundler::Source::Gemspec#checksum_store= Bundler::Source::Gemspec#gemspec Bundler::Source::Gemspec#to_s Bundler::Source::Metadata#hash Bundler::Source::Metadata#options Bundler::Source::Metadata#to_s Bundler::Source::Metadata#version_message Bundler::Source#identifier Bundler::SourceMap#locked_requirements Bundler::SourceMap#locked_specs Bundler::Source::Rubygems#local_only? Bundler::Source::Rubygems#no_remotes? Bundler::Source::Rubygems#name Bundler::Source::Rubygems#eql? Bundler::Source::Rubygems#hash Bundler::Source::Rubygems#include? Bundler::Source::Rubygems#options Bundler::Source::Rubygems#fetchers Bundler::Source::Rubygems#remote_fetchers Bundler::Source::Rubygems#specs Bundler::StubSpecification#stub= Bundler::Source::Rubygems#spec_names Bundler::Source::Rubygems#dependency_api_available? Bundler::Source::Rubygems#unmet_deps Bundler::Source::Rubygems#dependency_names_to_double_check Bundler::Source::Rubygems#cached_built_in_gem Bundler::Source::Rubygems#double_check_for Bundler::Source::RubygemsAggregate#source_map Bundler::Source::RubygemsAggregate#sources Bundler::Source::RubygemsAggregate#identifier Bundler::Source::RubygemsAggregate#to_s Bundler::Source::RubygemsAggregate#specs Bundler::SourceList#local_mode? Bundler::SourceList#implicit_global_source? Bundler::SourceList#clear_cache Bundler::Source::Rubygems#clear_cache Bundler::SourceList#add_global_rubygems_remote Bundler::Source::Rubygems#add_remote Bundler::SourceList#add_rubygems_source Bundler::Dsl#source Bundler::Source::Rubygems#to_gemfile Bundler::Source::Rubygems#to_s Bundler::Source::Rubygems#cooldown_for Bundler::Source::Rubygems::Remote#uri Bundler::Source::Rubygems::Remote#anonymized_uri Bundler::Source::Rubygems::Remote#original_uri Bundler::Source::Rubygems::Remote#to_s Bundler::Source::Rubygems::Remote#cooldown Bundler::Source::Rubygems::Remote#effective_cooldown Bundler::Source::Rubygems::Remote#cache_slug Bundler::SourceList#add_plugin_source Bundler::ProcessLock.lock Bundler::SafeMarshal.proc
require "rubygems"
require "bundler"
require "bundler/definition"
require "bundler/source/rubygems/remote"
require "bundler/plugin/api/source"
require "bundler/plugin/unloaded_source"
require "bundler/process_lock"
require "bundler/safe_marshal"
File.write("Gemfile",'gemspec')
spec = Gem::Specification.new("widget","1.2")
spec.authors = ["Test"]
spec.summary = "Local fixture"
File.write("widget.gemspec",spec.to_ruby)
dsl = Bundler::Dsl.new
dsl.gemspec
dsl.plugin("example")
dsl.env("APP_OPTION") { dsl.platform(:ruby) { dsl.gem("helper") } }
dsl.dependencies = dsl.dependencies.dup
p [dsl.dependencies.map(&:name),dsl.gemspecs.map(&:name)]
begin
  dsl.eval_gemfile("InvalidGemfile","unknown_directive 'item'") # outcome=BundlerDslError
rescue Bundler::Dsl::DSLError => err
  p [err.backtrace.any?,err.contents,err.description.include?("unknown_directive"),File.basename(err.dsl_path),err.status_code,err.to_s.include?("unknown_directive")]
end
begin
  dsl.unknown_directive("item") # outcome=BundlerGemfileError
rescue Bundler::GemfileError => err
  p err.class.name
end
source = Bundler::Source
gemspec = source::Gemspec.new("path"=>".","gemspec"=>spec)
gemspec.checksum_store = Bundler::Checksum::Store.new
p [gemspec.gemspec.name,gemspec.to_s]
sources = Bundler::SourceList.new
metadata = sources.metadata_source
p [metadata.hash.class.name,metadata.options,metadata.to_s,metadata.version_message(spec),metadata.identifier]
spec.source = gemspec
map = Bundler::SourceMap.new(sources,[Bundler::Dependency.new("widget",">= 1")],[spec])
p [map.locked_requirements.keys,map.locked_specs.map(&:name)]
rg = sources.global_rubygems_source
rg.local_only!
p [rg.local_only?,rg.no_remotes?,rg.name,rg.eql?(source::Rubygems.new),rg.hash.class.name,rg.include?(source::Rubygems.new),rg.options.keys,rg.fetchers.length,rg.remote_fetchers.length,rg.specs.class.name,rg.spec_names,rg.unmet_deps,rg.dependency_api_available?,rg.dependency_names_to_double_check,rg.caches.size > 0,rg.cached_built_in_gem(spec,local: true)]
rg.double_check_for(-> { ["widget"] })
aggregated = source::RubygemsAggregate.new(sources,map)
p [aggregated.identifier,aggregated.source_map == map,aggregated.sources == sources,aggregated.specs.class.name,aggregated.to_s]
p [sources.local_mode?,sources.implicit_global_source?]
sources.clear_cache
# Remote only receives a synthetic URI and an unauthenticated settings double.
settings = Bundler.settings
def settings.credentials_for(uri)
  nil
end
url = "https://fixture.invalid/"
sources.add_global_rubygems_remote(url)
sources.add_rubygems_source("remotes"=>["https://other.invalid/"])
dsl.source(url)
p [rg.to_gemfile,rg.to_s,rg.cooldown_for(url)]
remote = source::Rubygems::Remote.new(Gem::URI(url),cooldown: 3)
p [remote.uri.to_s,remote.anonymized_uri.to_s,remote.original_uri,remote.to_s,remote.cooldown,remote.effective_cooldown,remote.cache_slug.start_with?("fixture.invalid")]
plugin = Bundler::Plugin
def plugin.source(name)
  Bundler::Plugin::UnloadedSource
end
p sources.add_plugin_source("demo", "uri"=>"file:///local","type"=>"demo").name # outcome=test_double
Bundler::ProcessLock.lock(Dir.pwd) { puts "locked" }
p Bundler::SafeMarshal.proc.call(["safe"])
