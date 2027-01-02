# targets: Bundler::Resolver#start Bundler::Resolver::Base#[] Bundler::Resolver::Candidate#to_s Bundler::LazySpecification#name Bundler::GemVersionPromoter#level= Bundler::Resolver::Package#unlock? Bundler::SpecSet#add_originally_invalid_platforms! Bundler::Resolver::Base#get_package Bundler::Resolver::Base#explicitly_unlocked? Bundler::Resolver::Package#current_platform? Bundler::Resolver::Package#dependency Bundler::Resolver::Package#locked_version Bundler::Resolver::Package#prerelease_specified? Bundler::Resolver::Base#include_prereleases Bundler::Resolver::Package#consider_prereleases! Bundler::Resolver::Base#include_remote_specs Bundler::GemVersionPromoter#major? Bundler::GemVersionPromoter#minor? Bundler::Resolver#bundler_pinned_to_current_version? Bundler::Resolver#default_bundler_source Bundler::Resolver::Candidate#eql? Bundler::Resolver::Candidate#segments Bundler::Resolver::Candidate#prerelease? Bundler::Resolver::SpecGroup#to_s Bundler::Resolver#sort_versions_by_preferred Bundler::GemVersionPromoter#sort_versions Bundler::PubGrub::RubyGems#parse_constraint Bundler::PubGrub::RubyGems#parse_range Bundler::PubGrub::RubyGems#requirement_to_range Bundler::Resolver#no_versions_incompatibility_for Bundler::Resolver::Incompatibility#extended_explanation Bundler::Resolver#find_names_to_relax Bundler::Resolver#raise_incomplete! Bundler::Resolver::Base#unlock_names Bundler::Resolver::Base#delete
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
p [base.explicitly_unlocked?("demo"),pkg.current_platform?,pkg.dependency.name,pkg.locked_version.to_s,pkg.prerelease_specified?,pkg.unlock?]
base.include_prereleases(["demo"])
base.include_remote_specs(["demo"])
promoter = Bundler::GemVersionPromoter.new
promoter.level = :minor
p [promoter.major?,promoter.minor?]
solver = r.new(base,promoter)
p [solver.bundler_pinned_to_current_version?,solver.default_bundler_source]
candidates = %w[1.0 1.2 1.3.pre 2.0].map { |v| r::Candidate.new(v) }
p [candidates[0].eql?(candidates[1]),candidates.last.segments,candidates[2].prerelease?,r::SpecGroup.new([spec]).to_s]
p solver.sort_versions_by_preferred(pkg,candidates).map(&:to_s)
Bundler.ui = Bundler::UI::Silent.new
p solver.start.map(&:name)
req = Bundler::PubGrub::RubyGems.parse_constraint(pkg,">= 8")
term = Bundler::PubGrub::Term.new(req,true)
failure = solver.no_versions_incompatibility_for(pkg,term)
p [failure.to_s,failure.extended_explanation,solver.find_names_to_relax(failure)]
begin
  solver.raise_incomplete!([spec]) # outcome=BundlerGemNotFound
rescue Bundler::GemNotFound => e
  p e.class.name
end
base.unlock_names(["demo"])
base.delete([lazy])
p base["demo"].size
