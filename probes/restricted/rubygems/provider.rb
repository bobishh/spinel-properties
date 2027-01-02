# targets: Gem::Molinillo::UI#before_resolution Gem::Molinillo::UI#indicate_progress Gem::Molinillo::UI#debug Gem::Molinillo::UI#after_resolution Gem::Molinillo::UI#output Gem::Molinillo::UI#progress_rate Gem::Molinillo::UI#debug? Gem::Molinillo::CircularDependencyError#dependencies Gem::Molinillo::Resolver#specification_provider Gem::Molinillo::Resolver#resolver_ui Gem::Molinillo::Resolver#resolve Gem::Molinillo::Resolver::Resolution#started_at= Gem::Molinillo::Resolver::Resolution#iteration_rate= Gem::Molinillo::Resolver::Resolution#states= Gem::Molinillo::Resolver::Resolution#specification_provider Gem::Molinillo::Resolver::Resolution#resolver_ui Gem::Molinillo::Resolver::Resolution#base Gem::Molinillo::Resolver::Resolution#original_requested Gem::Molinillo::Delegates::ResolutionState#name Gem::Molinillo::Delegates::ResolutionState#requirement Gem::Molinillo::Delegates::ResolutionState#requirements Gem::Molinillo::Delegates::ResolutionState#activated Gem::Molinillo::Delegates::ResolutionState#depth Gem::Molinillo::Delegates::ResolutionState#possibilities Gem::Molinillo::Delegates::ResolutionState#conflicts Gem::Molinillo::Delegates::ResolutionState#unused_unwind_options Gem::Molinillo::SpecificationProvider#search_for Gem::Molinillo::SpecificationProvider#dependencies_for Gem::Molinillo::SpecificationProvider#name_for Gem::Molinillo::SpecificationProvider#name_for_locking_dependency_source Gem::Molinillo::SpecificationProvider#name_for_explicit_dependency_source Gem::Molinillo::SpecificationProvider#allow_missing? Gem::Molinillo::SpecificationProvider#dependencies_equal? Gem::Molinillo::SpecificationProvider#requirement_satisfied_by? Gem::Molinillo::SpecificationProvider#sort_dependencies Gem::Molinillo::Delegates::SpecificationProvider#search_for Gem::Molinillo::Delegates::SpecificationProvider#dependencies_for Gem::Molinillo::Delegates::SpecificationProvider#name_for Gem::Molinillo::Delegates::SpecificationProvider#name_for_locking_dependency_source Gem::Molinillo::Delegates::SpecificationProvider#name_for_explicit_dependency_source Gem::Molinillo::Delegates::SpecificationProvider#allow_missing? Gem::Molinillo::Delegates::SpecificationProvider#dependencies_equal? Gem::Molinillo::Delegates::SpecificationProvider#requirement_satisfied_by? Gem::Molinillo::Delegates::SpecificationProvider#sort_dependencies Gem::Molinillo::Resolver::Resolution#resolve Gem::Molinillo::VersionConflict#conflicts Gem::Molinillo::VersionConflict#specification_provider Gem::Molinillo::VersionConflict#message_with_trees
require "rubygems"
require "rubygems/vendored_molinillo"
require "set"
m = Gem::Molinillo
ui = Object.new.extend(m::UI)
provider = Object.new.extend(m::SpecificationProvider)
ui.before_resolution
ui.indicate_progress
ui.debug(1) { "testing" }
ui.after_resolution
p ui.output.equal?(STDOUT),ui.progress_rate,ui.debug?
g = m::DependencyGraph.new
opts = m::Resolver::Resolution::PossibilitySet.new([],["app-1"])
a = g.add_vertex("app",opts,true)
b = g.add_child_vertex("lib",m::Resolver::Resolution::PossibilitySet.new([],["lib-1"]),["app"],"lib")
begin
  g.add_edge(b,a,"app")
rescue m::CircularDependencyError => ex
  p ex.dependencies.to_a.sort
end
solver = m::Resolver.new(provider,ui)
p solver.specification_provider.equal?(provider),solver.resolver_ui.equal?(ui)
p solver.resolve([]).vertices
step = m::Resolver::Resolution.new(provider,ui,[],m::DependencyGraph.new)
step.started_at = Time.at(42)
step.iteration_rate = 50
step.states = [m::ResolutionState.empty]
p step.specification_provider.equal?(provider),step.resolver_ui.equal?(ui),step.base.vertices,step.original_requested
p step.name,step.requirement,step.requirements,step.activated.vertices,step.depth,step.possibilities,step.conflicts,step.unused_unwind_options
[provider,step].each do |pvd|
  p pvd.search_for("lib"),pvd.dependencies_for("lib-1"),pvd.name_for("lib"),pvd.name_for_locking_dependency_source,pvd.name_for_explicit_dependency_source
  p pvd.allow_missing?("lib"),pvd.dependencies_equal?(["lib"],["app"]),pvd.requirement_satisfied_by?("lib",g,"lib-1"),pvd.sort_dependencies(["app","lib"],g,{"lib"=>[]})
end
step.states = []
p step.resolve.vertices
begin
  solver.resolve(["missing"])
rescue m::VersionConflict => ex
  p ex.conflicts.keys,ex.specification_provider.equal?(provider),ex.message_with_trees
end
