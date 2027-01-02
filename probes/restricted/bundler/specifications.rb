# targets: Bundler::LazySpecification#source= Bundler::Source::Path#name Bundler::Index#<< Bundler::LazySpecification.from_spec Bundler::SpecSet#to_a Bundler::SpecSet#names Bundler::Source::Path#hash Bundler::LazySpecification#satisfies? Bundler::LazySpecification#source_changed? Bundler::LazySpecification#required_ruby_version Bundler::LazySpecification#required_rubygems_version Bundler::Index#size Bundler::Source::Path#to_s Bundler::SpecSet#delete Bundler::StubSpecification.from_stub Bundler::StubSpecification#source= Bundler::RemoteSpecification#source= Bundler::StubSpecification#ignored? Bundler::StubSpecification#missing_extensions? Bundler::StubSpecification#default_gem? Bundler::StubSpecification#stub Bundler::StubSpecification#extensions Bundler::RemoteSpecification#name Bundler::RemoteSpecification#full_name Bundler::StubSpecification#gem_build_complete_path Bundler::Index#merge! Bundler::Source#dependency_names= Bundler::Index#add_source Bundler::Source#double_check_for Bundler::RemoteSpecification#dependencies= Bundler::EndpointSpecification#created_at Bundler::RemoteSpecification#created_at= Bundler::EndpointSpecification#__swap__ Bundler::EndpointSpecification#dependencies Bundler::RemoteSpecification#__swap__ Bundler::RemoteSpecification#dependencies Bundler::EndpointSpecification#dependencies= Bundler::EndpointSpecification#remote= Bundler::EndpointSpecification#locked_platform= Bundler::EndpointSpecification#name Bundler::EndpointSpecification#version Bundler::EndpointSpecification#platform Bundler::EndpointSpecification#remote Bundler::EndpointSpecification#locked_platform Bundler::EndpointSpecification#fetch_platform Bundler::EndpointSpecification#insecurely_materialized? Bundler::EndpointSpecification#runtime_dependencies Bundler::FetchMetadata#matches_current_ruby? Bundler::FetchMetadata#matches_current_rubygems? Bundler::RemoteSpecification#remote= Bundler::RemoteSpecification#locked_platform= Bundler::RemoteSpecification#version Bundler::RemoteSpecification#platform Bundler::RemoteSpecification#remote Bundler::RemoteSpecification#locked_platform Bundler::RemoteSpecification#created_at Bundler::RemoteSpecification#fetch_platform Bundler::RemoteSpecification#insecurely_materialized? Bundler::RemoteSpecification#runtime_dependencies Bundler::EndpointSpecification#bindir Bundler::EndpointSpecification#checksum Bundler::EndpointSpecification#executables Bundler::EndpointSpecification#extensions Bundler::EndpointSpecification#inspect Bundler::EndpointSpecification#load_paths Bundler::EndpointSpecification#_local_specification Bundler::EndpointSpecification#raw_require_paths Bundler::EndpointSpecification#metadata Bundler::EndpointSpecification#post_install_message Bundler::EndpointSpecification#require_paths Bundler::RemoteSpecification#source Bundler::Source#path? Bundler::RemoteSpecification#git_version Bundler::RemoteSpecification#respond_to? Bundler::RemoteSpecification#sort_obj Bundler::RemoteSpecification#to_s Bundler::RemoteSpecification#<=> Bundler::StubSpecification#activated= Bundler::StubSpecification#base_dir= Bundler::StubSpecification#full_gem_path= Bundler::StubSpecification#ignored= Bundler::StubSpecification#activated? Bundler::StubSpecification#checksum Bundler::StubSpecification#full_gem_path Bundler::StubSpecification#full_require_paths Bundler::StubSpecification#ignored Bundler::StubSpecification#insecurely_materialized? Bundler::StubSpecification#inspect Bundler::StubSpecification#load_paths Bundler::StubSpecification#loaded_from Bundler::StubSpecification#manually_installed? Bundler::StubSpecification#matches_for_glob Bundler::StubSpecification#raw_require_paths Bundler::StubSpecification#require_paths Bundler::StubSpecification#to_yaml Bundler::LazySpecification#remote= Bundler::LazySpecification#force_ruby_platform! Bundler::LazySpecification#force_ruby_platform Bundler::LazySpecification#git_version Bundler::LazySpecification#inspect Bundler::LazySpecification#most_specific_locked_platform Bundler::LazySpecification#remote Bundler::LazySpecification#to_s Bundler::LazySpecification#materialize_for_cache Bundler::Index#inspect Bundler::SpecSet#length Bundler::SpecSet#size Bundler::SpecSet#empty? Bundler::SpecSet#find_by_name_and_platform Bundler::SpecSet#to_hash Bundler::SpecSet#sort! Bundler::SpecSet#to_s Bundler::SpecSet#what_required Bundler::SpecSet#materialized_for_all_platforms Bundler::SpecSet#<< Bundler::Source::Path#name= Bundler::Source::Path#version= Bundler::Source::Path#options Bundler::Source::Path#to_gemfile Bundler::Source#inspect Bundler::Source#dependency_names_to_double_check Bundler::Source#extension_cache_path Bundler::Source#version_message
require "rubygems"
require "bundler"
require "bundler/definition"
require "bundler/endpoint_specification"
require "bundler/stub_specification"
File.write("Gemfile",'gem "lib", path: "."')
spec = Gem::Specification.new do |s|
  s.name = "lib"
  s.version = "1.2"
  s.summary = "Example"
  s.authors = ["Test"]
  s.add_runtime_dependency "base",">= 1"
  s.metadata = {"category"=>"fixture"}
end
child = Gem::Specification.new { |s| s.name = "base"; s.version = "1.0" }
File.write("lib.gemspec",spec.to_ruby)
path = Bundler::Source::Path.new("path"=>".")
spec.source = path
spec.loaded_from = File.expand_path("lib.gemspec")
endpoint = Bundler::EndpointSpecification.new("lib","1.2","ruby",nil,[["base",[">= 1"]]],{"ruby"=>[">= 2"],"rubygems"=>[">= 2"],"created_at"=>["2023-01-02T00:00:00Z"]})
remote = Bundler::RemoteSpecification.new("lib","1.2","ruby",nil)
remote.source = path
remote.dependencies = spec.dependencies
remote.created_at = endpoint.created_at
endpoint.__swap__(spec)
remote.__swap__(spec)
endpoint.dependencies = remote.dependencies
[endpoint,remote].each do |s|
  s.remote = "offline"
  s.locked_platform = "ruby"
  p [s.name,s.version.to_s,s.platform.to_s,s.remote,s.locked_platform,s.created_at.year,s.fetch_platform.to_s,s.insecurely_materialized?,s.runtime_dependencies.map(&:name),s.matches_current_ruby?,s.matches_current_rubygems?]
end
p [endpoint.bindir,endpoint.checksum,endpoint.executables,endpoint.extensions,endpoint.inspect,endpoint.load_paths.size,endpoint.metadata,endpoint.post_install_message,endpoint.raw_require_paths,endpoint.require_paths,endpoint._local_specification]
p [remote.source.path?,remote.full_name,remote.git_version,remote.respond_to?(:authors),remote.sort_obj.map(&:to_s),remote.to_s,remote <=> remote]
stub = Bundler::StubSpecification.from_stub(spec)
stub.source = path
stub.activated = true
stub.base_dir = Dir.pwd
stub.full_gem_path = Dir.pwd
stub.ignored = false
p [stub.activated?,stub.checksum,stub.default_gem?,stub.extensions,stub.full_gem_path == Dir.pwd,stub.full_require_paths.size,File.basename(stub.gem_build_complete_path),stub.ignored,stub.ignored?,stub.insecurely_materialized?,stub.inspect,stub.load_paths.size,File.basename(stub.loaded_from),stub.manually_installed?,stub.matches_for_glob("no-file*.rb"),stub.missing_extensions?,stub.raw_require_paths,stub.require_paths,stub.stub.name,stub.to_yaml.include?("lib")]
lazy = Bundler::LazySpecification.from_spec(spec)
lazy.source = path
lazy.remote = "local"
lazy.force_ruby_platform!
p [lazy.force_ruby_platform,lazy.git_version,lazy.inspect,lazy.most_specific_locked_platform,lazy.remote,lazy.required_ruby_version.to_s,lazy.required_rubygems_version.to_s,lazy.satisfies?(Gem::Dependency.new("lib","~> 1")),lazy.source_changed?,lazy.to_s,lazy.materialize_for_cache.name]
index = Bundler::Index.new
other = Bundler::Index.new
index << spec
other << child
index.merge!(other)
index.add_source(other)
p [index.size,index.inspect.include?("lib")]
set = Bundler::SpecSet.new([spec,child])
p [set.length,set.size,set.empty?,set.find_by_name_and_platform("lib","ruby").name,set.to_a.map(&:name),set.to_hash.keys.sort,set.sort!.to_s,set.what_required(child).map(&:name),set.materialized_for_all_platforms.map(&:name)]
begin
  set << child # outcome=BundlerRemovedError
rescue Bundler::RemovedError => e
  p e.class.name
end
set.delete(spec)
p set.names
path.name = "lib"
path.version = "1.2"
path.dependency_names = ["base"]
p [path.name == File.basename(Dir.pwd),path.options.keys.sort,path.to_gemfile,path.to_s,path.hash.class.name,path.inspect.include?("Path"),path.dependency_names_to_double_check,path.double_check_for(["lib"]),path.extension_cache_path(spec),path.version_message(spec)]
