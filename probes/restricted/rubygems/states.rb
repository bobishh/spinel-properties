# targets: Gem::Molinillo::ResolutionState.members Gem::Molinillo::ResolutionState.inspect Gem::Molinillo::ResolutionState.keyword_init? Gem::Molinillo::ResolutionState.[] Gem::Molinillo::ResolutionState.new Gem::Molinillo::Resolver::Resolution::Conflict.members Gem::Molinillo::Resolver::Resolution::Conflict.inspect Gem::Molinillo::Resolver::Resolution::Conflict.keyword_init? Gem::Molinillo::Resolver::Resolution::Conflict.[] Gem::Molinillo::Resolver::Resolution::Conflict.new Gem::Molinillo::Resolver::Resolution::PossibilitySet.members Gem::Molinillo::Resolver::Resolution::PossibilitySet.inspect Gem::Molinillo::Resolver::Resolution::PossibilitySet.keyword_init? Gem::Molinillo::Resolver::Resolution::PossibilitySet.[] Gem::Molinillo::Resolver::Resolution::PossibilitySet.new Gem::Molinillo::Resolver::Resolution::UnwindDetails.members Gem::Molinillo::Resolver::Resolution::UnwindDetails.inspect Gem::Molinillo::Resolver::Resolution::UnwindDetails.keyword_init? Gem::Molinillo::Resolver::Resolution::UnwindDetails.[] Gem::Molinillo::Resolver::Resolution::UnwindDetails.new Gem::Molinillo::Resolver::Resolution::PossibilitySet#dependencies= Gem::Molinillo::Resolver::Resolution::PossibilitySet#possibilities= Gem::Molinillo::Resolver::Resolution::PossibilitySet#dependencies Gem::Molinillo::Resolver::Resolution::PossibilitySet#possibilities Gem::Molinillo::Resolver::Resolution::PossibilitySet#latest_version Gem::Molinillo::Resolver::Resolution::PossibilitySet#to_s Gem::Molinillo::ResolutionState.empty Gem::Molinillo::ResolutionState#name= Gem::Molinillo::ResolutionState#requirements= Gem::Molinillo::ResolutionState#requirement= Gem::Molinillo::ResolutionState#activated= Gem::Molinillo::ResolutionState#depth= Gem::Molinillo::ResolutionState#possibilities= Gem::Molinillo::ResolutionState#conflicts= Gem::Molinillo::ResolutionState#unused_unwind_options= Gem::Molinillo::ResolutionState#name Gem::Molinillo::ResolutionState#requirements Gem::Molinillo::ResolutionState#requirement Gem::Molinillo::ResolutionState#activated Gem::Molinillo::ResolutionState#depth Gem::Molinillo::ResolutionState#possibilities Gem::Molinillo::ResolutionState#conflicts Gem::Molinillo::ResolutionState#unused_unwind_options Gem::Molinillo::DependencyState#pop_possibility_state Gem::Molinillo::NoSuchDependencyError#dependency= Gem::Molinillo::NoSuchDependencyError#required_by= Gem::Molinillo::NoSuchDependencyError#message Gem::Molinillo::NoSuchDependencyError#dependency Gem::Molinillo::NoSuchDependencyError#required_by Gem::Molinillo::Resolver::Resolution::Conflict#requirement= Gem::Molinillo::Resolver::Resolution::Conflict#requirements= Gem::Molinillo::Resolver::Resolution::Conflict#existing= Gem::Molinillo::Resolver::Resolution::Conflict#possibility_set= Gem::Molinillo::Resolver::Resolution::Conflict#locked_requirement= Gem::Molinillo::Resolver::Resolution::Conflict#requirement_trees= Gem::Molinillo::Resolver::Resolution::Conflict#activated_by_name= Gem::Molinillo::Resolver::Resolution::Conflict#underlying_error= Gem::Molinillo::Resolver::Resolution::Conflict#requirement Gem::Molinillo::Resolver::Resolution::Conflict#requirements Gem::Molinillo::Resolver::Resolution::Conflict#existing Gem::Molinillo::Resolver::Resolution::Conflict#possibility_set Gem::Molinillo::Resolver::Resolution::Conflict#possibility Gem::Molinillo::Resolver::Resolution::Conflict#locked_requirement Gem::Molinillo::Resolver::Resolution::Conflict#requirement_trees Gem::Molinillo::Resolver::Resolution::Conflict#activated_by_name Gem::Molinillo::Resolver::Resolution::Conflict#underlying_error Gem::Molinillo::Resolver::Resolution::UnwindDetails#state_index= Gem::Molinillo::Resolver::Resolution::UnwindDetails#state_requirement= Gem::Molinillo::Resolver::Resolution::UnwindDetails#requirement_tree= Gem::Molinillo::Resolver::Resolution::UnwindDetails#conflicting_requirements= Gem::Molinillo::Resolver::Resolution::UnwindDetails#requirement_trees= Gem::Molinillo::Resolver::Resolution::UnwindDetails#requirements_unwound_to_instead= Gem::Molinillo::Resolver::Resolution::UnwindDetails#state_index Gem::Molinillo::Resolver::Resolution::UnwindDetails#state_requirement Gem::Molinillo::Resolver::Resolution::UnwindDetails#requirement_tree Gem::Molinillo::Resolver::Resolution::UnwindDetails#conflicting_requirements Gem::Molinillo::Resolver::Resolution::UnwindDetails#requirement_trees Gem::Molinillo::Resolver::Resolution::UnwindDetails#requirements_unwound_to_instead Gem::Molinillo::Resolver::Resolution::UnwindDetails#<=> Gem::Molinillo::Resolver::Resolution::UnwindDetails#reversed_requirement_tree_index Gem::Molinillo::Resolver::Resolution::UnwindDetails#unwinding_to_primary_requirement? Gem::Molinillo::Resolver::Resolution::UnwindDetails#sub_dependencies_to_avoid Gem::Molinillo::Resolver::Resolution::UnwindDetails#all_requirements
require "rubygems"
require "rubygems/vendored_molinillo"
m = Gem::Molinillo
r = m::Resolver::Resolution
[m::ResolutionState,r::Conflict,r::PossibilitySet,r::UnwindDetails].each do |klass|
  p klass.members,klass.inspect,klass.keyword_init?,klass[].to_a.length,klass.new.to_a.length
end
opts = r::PossibilitySet.new
opts.dependencies = ["dep"]
opts.possibilities = ["one","two"]
p opts.dependencies,opts.possibilities,opts.latest_version,opts.to_s
state = m::ResolutionState.empty
state.name = "app"
state.requirements = ["app","dep"]
state.requirement = "app"
state.activated = m::DependencyGraph.new
state.depth = 1
state.possibilities = [opts]
state.conflicts = {}
state.unused_unwind_options = []
p state.name,state.requirements,state.requirement,state.activated.vertices,state.depth,state.possibilities.map(&:to_s),state.conflicts,state.unused_unwind_options
dependency = m::DependencyState.new(*state.to_a)
p dependency.pop_possibility_state.depth
err = m::NoSuchDependencyError.new("old")
err.dependency = "dep"
err.required_by = ["app"]
p err.message,err.dependency,err.required_by
conflict = r::Conflict.new
conflict.requirement = "dep"
conflict.requirements = {"app"=>["dep"]}
conflict.existing = "one"
conflict.possibility_set = opts
conflict.locked_requirement = "one"
conflict.requirement_trees = [["app","dep"]]
conflict.activated_by_name = {"app"=>"one"}
conflict.underlying_error = err
p conflict.requirement,conflict.requirements,conflict.existing,conflict.possibility_set.to_s,conflict.possibility
p conflict.locked_requirement,conflict.requirement_trees,conflict.activated_by_name,conflict.underlying_error.message
u = r::UnwindDetails.new
u.state_index = 2
u.state_requirement = "app"
u.requirement_tree = ["app","dep"]
u.conflicting_requirements = ["dep"]
u.requirement_trees = conflict.requirement_trees
u.requirements_unwound_to_instead = []
p u.state_index,u.state_requirement,u.requirement_tree,u.conflicting_requirements,u.requirement_trees,u.requirements_unwound_to_instead
p u <=> u.dup,u.reversed_requirement_tree_index,u.unwinding_to_primary_requirement?,u.sub_dependencies_to_avoid,u.all_requirements
