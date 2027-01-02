# targets: Bundler::MatchMetadata#expanded_dependencies Bundler::MatchMetadata#matches_current_metadata? Bundler::MatchMetadata#matches_current_ruby? Bundler::MatchMetadata#matches_current_rubygems? Bundler::MatchMetadata#metadata_dependency
require "bundler"
require "bundler/match_metadata"
class FixtureRequirement
  include Bundler::MatchMetadata
  def initialize(ruby_req,gem_req)
    @required_ruby_version = Gem::Requirement.new(ruby_req)
    @required_rubygems_version = Gem::Requirement.new(gem_req)
  end
  def runtime_dependencies; [Gem::Dependency.new("fixture")]; end
end
[[">= 0",">= 0"],["> 999","< 999"],["< 999","> 999"]].each do |a,b|
  s = FixtureRequirement.new(a,b)
  p [:compatible, s.matches_current_ruby?, s.matches_current_rubygems?, s.matches_current_metadata?]
  p [:requires, s.expanded_dependencies.map(&:name), s.metadata_dependency("none",nil)]
end
