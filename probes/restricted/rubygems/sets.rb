# targets: Gem::SourceList.from Gem::SourceList#<< Gem::SourceList#append Gem::SourceList#prepend Gem::SourceList#each Gem::SourceList#each_source Gem::SourceList#first Gem::SourceList#sources Gem::SourceList#include? Gem::SourceList#to_a Gem::SourceList#to_ary Gem::SourceList#== Gem::SourceList#delete Gem::SourceList#replace Gem::SourceList#clear Gem::SourceList#empty? Gem::AvailableSet::Tuple.new Gem::AvailableSet::Tuple.members Gem::AvailableSet::Tuple.keyword_init? Gem::AvailableSet::Tuple.inspect Gem::AvailableSet::Tuple#spec= Gem::AvailableSet::Tuple#source= Gem::AvailableSet::Tuple#spec Gem::AvailableSet::Tuple#source Gem::AvailableSet::Tuple.[] Gem::AvailableSet#remote= Gem::AvailableSet#remote Gem::AvailableSet#empty? Gem::AvailableSet#add Gem::AvailableSet#<< Gem::AvailableSet#size Gem::AvailableSet#set Gem::AvailableSet#source_for Gem::AvailableSet#sorted Gem::AvailableSet#each Gem::AvailableSet#each_spec Gem::AvailableSet#match_platform! Gem::AvailableSet#prefetch Gem::AvailableSet#find_all Gem::Resolver::SpecSpecification#full_name Gem::AvailableSet#inject_into_list Gem::AvailableSet#remove_installed! Gem::AvailableSet#pick_best! Gem::AvailableSet#all_specs Gem::AvailableSet#to_request_set Gem::RequestSet#always_install Gem::DependencyList#add Gem::DependencyList#development= Gem::DependencyList#development Gem::DependencyList#inspect Gem::DependencyList#find_name Gem::DependencyList#ok? Gem::DependencyList#ok_to_remove? Gem::DependencyList#spec_predecessors Gem::DependencyList#dependency_order Gem::DependencyList#each Gem::DependencyList#tsort_each_node Gem::DependencyList#tsort_each_child Gem::DependencyList#remove_specs_unsatisfied_by Gem::DependencyList#specs Gem::DependencyList#remove_by_name Gem::DependencyList#why_not_ok? Gem::DependencyList#clear
require "rubygems"
require "rubygems/available_set"
require "rubygems/dependency_list"
require "rubygems/source_list"
require "rubygems/resolver"
list = Gem::SourceList.from(["https://a.invalid/"])
list << "https://b.invalid/"
list.append("https://c.invalid/")
list.prepend("https://d.invalid/")
list.each { |source| p source }
list.each_source { |source| p source.uri.to_s }
p list.first.uri.to_s,list.sources.length,!!list.include?("https://a.invalid/"),list.to_a,list.to_ary,list == list.dup
list.delete("https://b.invalid/")
list.replace(["https://a.invalid/"])
source = list.first
list.clear
p list.empty?
a = Gem::Specification.new("sample_dep","1")
b = Gem::Specification.new("sample_dep","2")
top = Gem::Specification.new("sample_app","1")
top.add_dependency("sample_dep",">= 2")
tuple = Gem::AvailableSet::Tuple.new(a,source)
p Gem::AvailableSet::Tuple.members,Gem::AvailableSet::Tuple.keyword_init?,Gem::AvailableSet::Tuple.inspect
tuple.spec = b
tuple.source = source
p tuple.spec.full_name,tuple.source.uri.to_s,Gem::AvailableSet::Tuple[a,source].spec.full_name
set = Gem::AvailableSet.new
set.remote = false
p set.remote,set.empty?
set.add(a,source)
set << [[b,source]]
p set.size,set.set.size,set.source_for(a).uri.to_s,set.sorted.map { |t| t.spec.full_name }
set.each { |t| p t.spec.name }
set.each_spec { |spec| p spec.version.to_s }
set.match_platform!
dep = top.dependencies.first
request = Gem::Resolver::DependencyRequest.new(dep,nil)
set.prefetch([request])
p set.find_all(request).map(&:full_name)
deps = Gem::DependencyList.new
set.inject_into_list(deps)
set.remove_installed!(dep)
set.pick_best!
p set.all_specs.map(&:full_name),set.to_request_set.always_install.map(&:full_name)
deps.add(top)
deps.development = false
p deps.development,deps.inspect.include?("sample_app"),deps.find_name(b.full_name).name,deps.ok?,deps.ok_to_remove?(b.full_name)
p deps.spec_predecessors[b].map(&:name),deps.dependency_order.map(&:name)
deps.each { |spec| p spec.full_name }
deps.tsort_each_node { |spec| p spec.name }
deps.tsort_each_child(top) { |spec| p spec.name }
deps.remove_specs_unsatisfied_by({"sample_dep"=>dep})
p deps.specs.map(&:full_name)
deps.remove_by_name(b.full_name)
p deps.why_not_ok?.keys
deps.clear
p deps.specs
