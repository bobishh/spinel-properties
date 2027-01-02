# targets: Bundler::PubGrub::RubyGems#requirement_to_range Bundler::PubGrub::RubyGems#parse_range Bundler::PubGrub::StaticPackageSource#parse_dependency Bundler::PubGrub::StaticPackageSource#root_dependencies Bundler::PubGrub::StaticPackageSource#all_versions_for Bundler::PubGrub::BasicPackageSource#versions_for Bundler::PubGrub::BasicPackageSource#incompatibilities_for Bundler::PubGrub::BasicPackageSource#no_versions_incompatibility_for Bundler::PubGrub::VersionSolver#logger Bundler::PubGrub::VersionSolver#source Bundler::PubGrub::VersionSolver#strategy Bundler::PubGrub::VersionSolver#work Bundler::PubGrub::Strategy#next_package_and_version Bundler::PubGrub::FailureWriter#write
require "rubygems"
require "bundler/vendored_pub_grub"
pub = Bundler::PubGrub
source = pub::StaticPackageSource.new do |dsl|
  dsl.root(deps: {"widget"=>">= 1"})
  dsl.add("widget","1.0")
  dsl.add("widget","2.0")
end
requirement = Gem::Requirement.new(">= 1")
p [pub::RubyGems.requirement_to_range(requirement).to_s,pub::RubyGems.parse_range("~> 1.0").to_s]
constraint = source.parse_dependency("widget",">= 1")
term = pub::Term.new(constraint,true)
p [source.root_dependencies.keys,source.all_versions_for("widget").map(&:to_s),source.versions_for("widget").map(&:to_s)]
p source.incompatibilities_for("widget",Gem::Version.new("1.0")).size
p source.no_versions_incompatibility_for("widget",term).to_s
solver = pub::VersionSolver.new(source: source)
p [solver.source == source,solver.logger.class,solver.strategy.class,solver.work]
p solver.strategy.next_package_and_version([["widget",constraint.range]]).map(&:to_s)
bad = pub::StaticPackageSource.new do |dsl|
  dsl.root(deps: {"widget"=>"> 2"})
  dsl.add("widget","1.0")
end
begin
  pub::VersionSolver.new(source: bad).solve
rescue pub::SolveFailure => error
  p pub::FailureWriter.new(error.incompatibility).write
end
