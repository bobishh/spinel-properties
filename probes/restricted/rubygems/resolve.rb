# targets: Gem::Resolver::DependencyRequest#to_s Gem::Resolver::DependencyRequest#name Gem::Resolver::DependencyRequest#development? Gem::Resolver::DependencyRequest#explicit? Gem::Resolver::DependencyRequest#implicit? Gem::Resolver::DependencyRequest#match? Gem::Resolver::DependencyRequest#matches_spec? Gem::Resolver::DependencyRequest#== Gem::Resolver::DependencyRequest#requirement Gem::Resolver::DependencyRequest#dependency Gem::Resolver::DependencyRequest#requester Gem::Resolver::DependencyRequest#type Gem::Resolver::DependencyRequest#request_context Gem::Resolver#development= Gem::Resolver#development_shallow= Gem::Resolver#ignore_dependencies= Gem::Resolver#skip_gems= Gem::Resolver#soft_missing= Gem::Resolver#development Gem::Resolver#development_shallow Gem::Resolver#ignore_dependencies Gem::Resolver#skip_gems Gem::Resolver#soft_missing Gem::Resolver#debug? Gem::Resolver#explain Gem::Resolver#explain_list Gem::Resolver#find_possible Gem::Resolver::SpecSpecification#name Gem::Resolver#select_local_platforms Gem::Resolver#search_for Gem::Resolver::ActivationRequest#== Gem::Resolver::ActivationRequest#eql? Gem::Resolver::ActivationRequest#hash Gem::Resolver::ActivationRequest#development? Gem::Resolver::ActivationRequest#full_name Gem::Resolver::ActivationRequest#full_spec Gem::Resolver::ActivationRequest#name Gem::Resolver::ActivationRequest#version Gem::Resolver::ActivationRequest#platform Gem::Resolver::ActivationRequest#inspect Gem::Resolver::ActivationRequest#installed? Gem::Resolver::ActivationRequest#parent Gem::Resolver::ActivationRequest#request Gem::Resolver::ActivationRequest#spec Gem::Resolver::ActivationRequest#to_s Gem::Resolver::SpecSpecification#version Gem::Resolver::SpecSpecification#hash Gem::Resolver::SpecSpecification#platform Gem::Resolver::SpecSpecification#dependencies Gem::Resolver::SpecSpecification#required_ruby_version Gem::Resolver::SpecSpecification#required_rubygems_version Gem::Resolver::Specification#set Gem::Resolver::Specification#source Gem::Resolver::Specification#spec Gem::Resolver::LocalSpecification#local? Gem::Resolver::LocalSpecification#installable_platform? Gem::Resolver#requests Gem::Resolver#dependencies_for Gem::Resolver#name_for Gem::Resolver#allow_missing? Gem::Resolver#requirement_satisfied_by? Gem::Resolver#sort_dependencies Gem::Resolver::Conflict#== Gem::Resolver::Conflict#activated Gem::Resolver::Conflict#dependency Gem::Resolver::Conflict#failed_dep Gem::Resolver::Conflict#conflicting_dependencies Gem::Resolver::Conflict#explain Gem::Resolver::Conflict#explanation Gem::Resolver::Conflict#for_spec? Gem::Resolver::Conflict#request_path Gem::Resolver::Conflict#requester Gem::Resolver::RequirementList#empty? Gem::Resolver::RequirementList#add Gem::Resolver::RequirementList#each Gem::Resolver::RequirementList#next5 Gem::Resolver::RequirementList#remove Gem::Resolver::RequirementList#size Gem::Resolver::DependencyRequest#pretty_print Gem::Resolver::Conflict#pretty_print Gem::Resolver#stats Gem::Resolver::Stats#record_depth Gem::Resolver::Stats#record_requirements Gem::Resolver::Stats#requirement! Gem::Resolver::Stats#backtracking! Gem::Resolver::Stats#iteration! Gem::Resolver::Stats#display Gem::Resolver#activation_request
require "rubygems"
require "rubygems/resolver"
require "rubygems/available_set"
require "pp"
r = Gem::Resolver
s = Gem::Specification.new("example_app","1")
s.add_dependency("example_dep",">=2")
t = Gem::Specification.new("example_dep","2")
set = Gem::AvailableSet.new
source = Gem::Source.new("https://example.invalid/")
set.add(s,source).add(t,source)
dep = Gem::Dependency.new("example_app","~>1")
req = r::DependencyRequest.new(dep,nil)
p req.to_s,req.name,req.development?,req.explicit?,req.implicit?,req.match?(s),req.matches_spec?(s),req == req.dup,req.requirement.to_s,req.dependency.to_s,req.requester,req.type,req.request_context
solver = r.new([dep],set)
solver.development = false
solver.development_shallow = true
solver.ignore_dependencies = false
solver.skip_gems = {}
solver.soft_missing = false
p solver.development,solver.development_shallow,solver.ignore_dependencies,solver.skip_gems,solver.soft_missing,solver.debug?
solver.explain(:request,req)
solver.explain_list(:requests) { [req] }
possible,all = solver.find_possible(req)
p possible.map(&:name),solver.select_local_platforms(all).map(&:name)
act = solver.search_for(req).first
p act == act.dup,act.eql?(act.dup),act.hash == act.dup.hash,act.development?,act.full_name,act.full_spec.name,act.name,act.version.to_s,act.platform.to_s
p act.inspect.include?("ActivationRequest"),act.installed?,act.parent,act.request.to_s,act.spec.name,act.to_s
spec = act.spec
p spec.full_name,spec.version.to_s,spec.hash == spec.dup.hash,spec.name,spec.platform.to_s,spec.dependencies.map(&:name),spec.required_ruby_version.to_s,spec.required_rubygems_version.to_s
p spec.set.equal?(set),spec.source.uri.to_s,spec.spec.name,spec.local?,spec.installable_platform?
p solver.requests(spec,act).map(&:to_s),solver.dependencies_for(act).map(&:to_s),solver.name_for(req),solver.allow_missing?(req)
g = Gem::Molinillo::DependencyGraph.new
g.add_vertex(req.name,nil,true)
p solver.requirement_satisfied_by?(req,g,act),solver.sort_dependencies([req],g,{}).map(&:name)
bad = r::DependencyRequest.new(Gem::Dependency.new("example_app","=2"),nil)
conflict = r::Conflict.new(bad,act)
p conflict == conflict.dup,conflict.activated.name,conflict.dependency.to_s,conflict.failed_dep.to_s,conflict.conflicting_dependencies.map(&:to_s)
p conflict.explain,conflict.explanation,conflict.for_spec?(s),conflict.request_path(act),conflict.requester
queue = r::RequirementList.new
p queue.empty?
queue.add(req)
queue.add(bad)
queue.each { |item| p item.to_s }
p queue.next5.map(&:to_s),queue.remove.to_s,queue.size
[req,conflict].each do |item|
  txt = +""
  q = PP.new(txt)
  q.guard_inspect_key { item.pretty_print(q) }
  q.flush
  p txt.include?("example_app")
end
stats = solver.stats
stats.record_depth([req])
stats.record_requirements([req,bad])
stats.requirement!
stats.backtracking!
stats.iteration!
stats.display
begin
  solver.activation_request(req,possible) # outcome ArgumentError
rescue ArgumentError => ex
  raise unless ex.message.include?("given 3, expected 2")
  p ex.message
end
