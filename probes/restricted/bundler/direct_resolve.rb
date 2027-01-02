# targets: Bundler::Resolver::Base#locked_specs Bundler::Resolver::Base#base_requirements Bundler::Resolver::Base#packages Bundler::Resolver::Base#requirements Bundler::Resolver::Base#source_requirements Bundler::Resolver::Package#name Bundler::Resolver::Package#platforms Bundler::Resolver::Package#platform_specs Bundler::Resolver::Package#to_s Bundler::Resolver::Package#hash Bundler::Resolver::Package#== Bundler::Resolver::Package#top_level? Bundler::Resolver::Package#root? Bundler::Resolver::Package#meta? Bundler::Resolver::Package#prefer_local? Bundler::Resolver::Package#force_ruby_platform? Bundler::Resolver::Package#ignores_prereleases? Bundler::Resolver::Package#consider_prereleases! Bundler::Resolver::Package#consider_remote_versions! Bundler::Resolver::SpecGroup#name Bundler::Resolver::SpecGroup#version Bundler::Resolver::SpecGroup#specs Bundler::Resolver::SpecGroup#source Bundler::Resolver::SpecGroup#dependencies Bundler::Resolver::SpecGroup#empty? Bundler::Resolver::SpecGroup#== Bundler::Resolver::SpecGroup#merge Bundler::Resolver::SpecGroup#to_specs Bundler::Resolver::Candidate#version Bundler::Resolver::Candidate#dependencies Bundler::Resolver::Candidate#to_specs Bundler::Resolver::Candidate#== Bundler::Resolver::Candidate#<=> Bundler::Resolver::Candidate#hash Bundler::GemVersionPromoter#pre= Bundler::GemVersionPromoter#strict= Bundler::GemVersionPromoter#strict Bundler::GemVersionPromoter#pre Bundler::GemVersionPromoter#pre? Bundler::GemVersionPromoter#sort_versions Bundler::GemVersionPromoter#filter_versions Bundler::Resolver#setup_solver Bundler::Resolver#name_for_explicit_dependency_source Bundler::Resolver#parse_dependency Bundler::Resolver#source_for Bundler::Resolver#versions_for Bundler::Resolver#all_versions_for Bundler::Resolver#debug? Bundler::Resolver#solve_versions Bundler::Resolver::Strategy#next_package_and_version Bundler::Resolver#incompatibilities_for Bundler::Resolver::Root#root? Bundler::Resolver::Root#meta? Bundler::Resolver#cooldown_skipped
require "rubygems"
require "bundler"
require "bundler/definition"
require "bundler/resolver"
File.write("Gemfile",'gem "demo", path: "."')
spec = Gem::Specification.new("demo","1.0")
spec.summary = "Local library"
spec.authors = ["Test"]
File.write("demo.gemspec",spec.to_ruby)
source = Bundler::Source::Path.new("path"=>".")
spec.source = source
lazy = Bundler::LazySpecification.from_spec(spec)
locked = Bundler::SpecSet.new([lazy])
platforms = []
locked.add_originally_invalid_platforms!(platforms,["ruby"])
p platforms
r = Bundler::Resolver
dep = Bundler::Dependency.new("demo",">= 1")
base = r::Base.new({default: source},[dep],Bundler::SpecSet.new([lazy]),["ruby"],{locked_specs: locked,unlock: ["demo"],explicit_unlocks: ["demo"]})
pkg = base.get_package("demo")
p [base.locked_specs.size,base.base_requirements.keys,base.packages.keys,base.requirements.size,base.source_requirements.keys]
p [pkg.name,pkg.platforms.map(&:to_s),pkg.platform_specs([spec]).size,pkg.to_s,pkg.hash.class,pkg == pkg]
p [pkg.top_level?,pkg.root?,pkg.meta?,pkg.prefer_local?,pkg.force_ruby_platform?,pkg.ignores_prereleases?]
pkg.consider_prereleases!
pkg.consider_remote_versions!
p [pkg.prefer_local?,pkg.ignores_prereleases?]
group = r::SpecGroup.new([spec])
other = r::SpecGroup.new([spec])
p [group.name,group.version.to_s,group.specs.size,group.source.class,group.dependencies.size,group.empty?,group == other,!!group.merge(other)]
p group.to_specs(false,nil).map(&:name)
one = r::Candidate.new("1.0",group: group)
two = r::Candidate.new("2.0")
p [one.version.to_s,one.dependencies.size,one.to_specs(pkg,nil).size,one == two,one <=> two,one.hash.class]
promoter = Bundler::GemVersionPromoter.new
promoter.pre = false
promoter.strict = true
p [promoter.strict,promoter.pre,promoter.pre?]
p promoter.sort_versions(pkg,[two,one]).map(&:to_s)
p promoter.filter_versions(pkg,[two,one]).map(&:to_s)
Bundler.ui = Bundler::UI::Silent.new
solver = r.new(base,promoter)
solver.start
root, logger = solver.setup_solver
p [root.meta?,root.root?,solver.debug?,solver.name_for_explicit_dependency_source,solver.source_for("demo").class]
p solver.solve_versions(root: root,logger: logger).map(&:name)
req = solver.parse_dependency(pkg,dep.requirement)
p [solver.cooldown_skipped.size,solver.all_versions_for(pkg).map(&:to_s),solver.versions_for(pkg,req.range).map(&:to_s),solver.incompatibilities_for(pkg,one).size]
p r::Strategy.new(solver).next_package_and_version([[pkg,req.range]]).map(&:to_s)
