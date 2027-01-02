# targets: Bundler::LazySpecification#dependencies= Bundler::LazySpecification#required_ruby_version= Bundler::LazySpecification#required_rubygems_version= Bundler::LazySpecification#force_ruby_platform= Bundler::LazySpecification#most_specific_locked_platform= Bundler::LazySpecification#source Bundler::LazySpecification#version Bundler::LazySpecification#name_tuple Bundler::LazySpecification#full_name Bundler::LazySpecification#platform Bundler::LazySpecification#lock_name Bundler::LazySpecification#to_lock Bundler::LazySpecification#dependencies Bundler::LazySpecification#== Bundler::LazySpecification#eql? Bundler::LazySpecification#hash Bundler::LazySpecification#runtime_dependencies Bundler::LazySpecification#replace_source_with! Bundler::LazySpecification#materialize_for_installation Bundler::Index#empty? Bundler::Index#each Bundler::Index#search Bundler::Index#local_search Bundler::LazySpecification#materialized_for_installation Bundler::LazySpecification#incomplete? Bundler::LazySpecification#materialization Bundler::LazySpecification#missing? Bundler::Materialization#complete? Bundler::Materialization#specs Bundler::Materialization#dependencies Bundler::Materialization#materialized_spec Bundler::Materialization#completely_missing_specs Bundler::Materialization#partially_missing_specs Bundler::Materialization#incomplete_specs Bundler::SpecSet#for Bundler::SpecSet#materialize Bundler::SpecSet#missing_specs_for Bundler::SpecSet#missing_specs Bundler::SpecSet#partially_missing_specs Bundler::SpecSet#incomplete_specs Bundler::SpecSet#insecurely_materialized_specs Bundler::SpecSet#version_for Bundler::SpecSet#validate_deps Bundler::SpecSet#valid? Bundler::SpecSet#specs_with_additional_variants_from Bundler::SpecSet#incomplete_for_platform? Bundler::SpecSet#incomplete_specs_for_platform Bundler::SpecSet#remove_invalid_platforms! Bundler::SpecSet#add_extra_platforms! Bundler::SpecSet#normalize_platforms! Bundler::SpecSet#delete_by_name Bundler::SpecSet#[]= Bundler::Index.build Bundler::Index#add Bundler::Index#sources Bundler::Index#[] Bundler::Index#subset? Bundler::Index#dependencies_eql? Bundler::Index#dependency_names Bundler::Index#unmet_dependency_names Bundler::Index#use Bundler::StubSpecification#stub= Bundler::EndpointSpecification#dependencies
require "rubygems"
require "bundler"
require "bundler/definition"
require "bundler/endpoint_specification"
require "bundler/stub_specification"
File.write("Gemfile", 'gem "demo", path: "."')
spec = Gem::Specification.new("demo","1.0")
spec.summary = "Example"
spec.authors = ["Test"]
File.write("demo.gemspec",spec.to_ruby)
spec.source = Bundler::Source::Path.new("path"=>".")
lazy = Bundler::LazySpecification.from_spec(spec)
lazy.dependencies = spec.dependencies
lazy.required_ruby_version = spec.required_ruby_version
lazy.required_rubygems_version = spec.required_rubygems_version
lazy.force_ruby_platform = false
lazy.most_specific_locked_platform = nil
p [lazy.source.class,lazy.version.to_s,lazy.name_tuple.name,lazy.full_name,lazy.lock_name,lazy.platform.to_s,lazy.to_lock]
p [lazy == lazy,lazy.eql?(lazy),lazy.hash.class,lazy.dependencies.size,lazy.runtime_dependencies.size,lazy.replace_source_with!(spec.source)]
p [lazy.materialize_for_installation.name,lazy.materialized_for_installation.name,lazy.materialization.name,lazy.missing?,lazy.incomplete?]
dep = Bundler::Dependency.new("demo", ">= 1")
material = Bundler::Materialization.new(dep,nil,candidates: [lazy])
p [material.complete?,material.specs.size,material.dependencies.size,material.materialized_spec.name]
p [material.completely_missing_specs.size,material.partially_missing_specs.size,material.incomplete_specs.size]
set = Bundler::SpecSet.new([lazy])
p [set.for([dep]).size,set.materialize([dep]).size,set.missing_specs_for([dep]).size,set.missing_specs.size,set.partially_missing_specs.size,set.incomplete_specs.size,set.insecurely_materialized_specs.size]
p [set.version_for("demo").to_s,set.validate_deps(spec),set.valid?(spec),set.specs_with_additional_variants_from(set).size]
p [set.incomplete_for_platform?([dep],"ruby"),set.incomplete_specs_for_platform([dep],"ruby").size]
platforms = ["ruby"]
set.remove_invalid_platforms!([dep],platforms)
set.add_extra_platforms!(platforms)
set.normalize_platforms!([dep],platforms)
p platforms.map(&:to_s)
set.delete_by_name("demo")
set["demo"] = lazy
p set.size
index = Bundler::Index.build { |i| i.add(spec) }
index.each { |s| p s.name }
p [index.empty?,index.sources.size,index.search("demo").size,index.local_search("demo").size,index["demo"].size,index.subset?(index)]
p [index.dependency_names,index.unmet_dependency_names,index.dependencies_eql?(spec,spec)]
index.use(Bundler::Index.new)
p index.size
stub = Bundler::StubSpecification.from_stub(spec)
stub.stub = spec
p stub.stub.name
endpoint = Bundler::EndpointSpecification.new("demo","1.0","ruby",nil,[["base",[">= 1"]]],{})
p endpoint.dependencies.map(&:name)
