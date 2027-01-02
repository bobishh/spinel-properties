# targets: Bundler::PubGrub::VersionSolver#solution Bundler::PubGrub::PartialSolution#decision_level Bundler::PubGrub::PartialSolution#assignments Bundler::PubGrub::Assignment#term Bundler::PubGrub::VersionSolver#solve Bundler::PubGrub::Incompatibility#eql? Bundler::PubGrub::VersionConstraint#to_s Bundler::PubGrub::Term#to_s Bundler::PubGrub::Incompatibility::NoVersions.new Bundler::PubGrub::Incompatibility#to_s Bundler::PubGrub::Incompatibility#conflict? Bundler::PubGrub.logger Bundler::PubGrub.logger= Bundler::PubGrub::StaticPackageSource::DSL#root Bundler::PubGrub::StaticPackageSource::DSL#add Bundler::PubGrub::VersionSolver#solved? Bundler::PubGrub::VersionSolver#result Bundler::PubGrub::Strategy#next_package_and_version Bundler::PubGrub::BasicPackageSource#versions_for Bundler::PubGrub::BasicPackageSource#incompatibilities_for Bundler::PubGrub::StaticPackageSource#root_dependencies Bundler::PubGrub::StaticPackageSource#parse_dependency Bundler::PubGrub::StaticPackageSource#all_versions_for Bundler::PubGrub::StaticPackageSource#dependencies_for Bundler::PubGrub::PartialSolution#attempted_solutions Bundler::PubGrub::RubyGems#requirement_to_constraint Bundler::PubGrub::PartialSolution#satisfier Bundler::PubGrub::Assignment#index Bundler::PubGrub::Assignment#decision_level Bundler::PubGrub::Assignment#decision? Bundler::PubGrub::Assignment#cause Bundler::PubGrub::PartialSolution#backtrack Bundler::PubGrub::BasicPackageSource#no_versions_incompatibility_for Bundler::PubGrub::Incompatibility#failure? Bundler::PubGrub::Incompatibility::ConflictCause.new Bundler::PubGrub::Incompatibility::NoVersions#constraint Bundler::PubGrub::SolveFailure#explanation Bundler::PubGrub::Incompatibility::ConflictCause#conflict Bundler::PubGrub::Incompatibility::ConflictCause#other Bundler::PubGrub::FailureWriter#write Bundler::PubGrub::SolveFailure#incompatibility Bundler::PubGrub::SolveFailure#to_s Bundler::PubGrub::Incompatibility::InvalidDependency.inspect Bundler::PubGrub::Incompatibility::InvalidDependency.keyword_init? Bundler::PubGrub::Incompatibility::InvalidDependency.members Bundler::PubGrub::Incompatibility::NoVersions.inspect Bundler::PubGrub::Incompatibility::NoVersions.keyword_init? Bundler::PubGrub::Incompatibility::NoVersions.members Bundler::PubGrub::Incompatibility::ConflictCause.inspect Bundler::PubGrub::Incompatibility::ConflictCause.keyword_init? Bundler::PubGrub::Incompatibility::ConflictCause.members Bundler::PubGrub::Incompatibility::InvalidDependency.[] Bundler::PubGrub::Incompatibility::InvalidDependency#package= Bundler::PubGrub::Incompatibility::InvalidDependency#constraint= Bundler::PubGrub::Incompatibility::InvalidDependency#package Bundler::PubGrub::Incompatibility::InvalidDependency#constraint Bundler::PubGrub::Incompatibility::InvalidDependency.new Bundler::PubGrub::Incompatibility::NoVersions.[] Bundler::PubGrub::Incompatibility::NoVersions#constraint= Bundler::PubGrub::Incompatibility::ConflictCause.[] Bundler::PubGrub::Incompatibility::ConflictCause#incompatibility= Bundler::PubGrub::Incompatibility::ConflictCause#satisfier= Bundler::PubGrub::Incompatibility::ConflictCause#incompatibility Bundler::PubGrub::Incompatibility::ConflictCause#satisfier Bundler::PubGrub::Incompatibility#inspect Bundler::PubGrub::Incompatibility#pretty_print Bundler::PubGrub::Incompatibility#external_incompatibilities Bundler::PubGrub::BasicPackageSource#all_versions_for Bundler::PubGrub::BasicPackageSource#dependencies_for Bundler::PubGrub::BasicPackageSource#parse_dependency Bundler::PubGrub::BasicPackageSource#root_dependencies
require "rubygems"
require "bundler/vendored_pub_grub"
require "pp"
pub = Bundler::PubGrub
pub.logger = pub.logger
source = pub::StaticPackageSource.new do |dsl|
  dsl.root(deps: {"app"=>">= 1", "base"=>"< 2"})
  dsl.add("app", "2", deps: {"base"=>">= 2"})
  dsl.add("app", "1", deps: {"base"=>"~> 1.0"})
  dsl.add("base", "1")
  dsl.add("base", "2")
end
solver = pub::VersionSolver.new(source: source)
p [solver.solved?,solver.result["app"].to_s,solver.solved?,solver.solution.attempted_solutions]
p source.dependencies_for("app",Gem::Version.new("1"))
constraint = pub::RubyGems.requirement_to_constraint("app",Gem::Requirement.new(">= 1"))
term = pub::Term.new(constraint,true)
p [solver.solution.satisfier(term).term.to_s,solver.solution.assignments.map { |a| [a.index,a.decision_level,a.decision?,a.cause.class.name] }]
solver.solution.backtrack(1)
p solver.solution.decision_level
bad = pub::StaticPackageSource.new do |dsl|
  dsl.root(deps: {"app"=>"> 3"})
  dsl.add("app","2")
end
begin
  pub::VersionSolver.new(source: bad).solve # outcome=PubGrubSolveFailure
rescue pub::SolveFailure => error
  p [error.explanation,error.incompatibility.failure?,error.to_s]
end
ic = pub::Incompatibility
invalid = ic::InvalidDependency
none = ic::NoVersions
conflict = ic::ConflictCause
p [invalid.inspect,invalid.keyword_init?,invalid.members,none.inspect,none.keyword_init?,none.members,conflict.inspect,conflict.keyword_init?,conflict.members]
a = invalid["other",constraint]
a.package = "app"
a.constraint = constraint
p [a.package,a.constraint.to_s,a == invalid.new("app",constraint)]
b = none[constraint]
b.constraint = constraint
p [b.constraint.to_s,b == none.new(constraint)]
ia = ic.new([term],cause: a)
ib = ic.new([term],cause: b)
c = conflict[ia,ib]
c.incompatibility = ib
c.satisfier = ia
p [c.incompatibility.to_s,c.satisfier.to_s,c.other == c.satisfier,c.conflict == c.incompatibility,c == conflict.new(ib,ia)]
p [ia.eql?(ib),ia.inspect,ia.conflict?,ia.failure?,PP.pp(ia,+"").include?("app")]
begin
  ia.external_incompatibilities # outcome=NameError
rescue NameError => e
  raise unless e.name == :this
  p [e.class.name,e.name]
end
abstract = pub::BasicPackageSource.new
begin
  abstract.all_versions_for("app") # outcome=NotImplementedError
rescue NotImplementedError => e
  p e.class.name
end
begin
  abstract.dependencies_for("app",Gem::Version.new("1")) # outcome=NotImplementedError
rescue NotImplementedError => e
  p e.class.name
end
begin
  abstract.parse_dependency("app",">= 1") # outcome=NotImplementedError
rescue NotImplementedError => e
  p e.class.name
end
begin
  abstract.root_dependencies # outcome=NotImplementedError
rescue NotImplementedError => e
  p e.class.name
end
