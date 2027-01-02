# targets: Bundler.local_platform Bundler.generic_local_platform Bundler::MatchPlatform#installable_on_platform? Bundler::MatchPlatform.generic_local_platform_is_ruby? Bundler::MatchPlatform.select_all_platform_match Bundler::MatchPlatform.select_best_local_platform_match Bundler::MatchPlatform.select_best_platform_match Bundler::ForcePlatform#default_force_ruby_platform
require "bundler"
require "bundler/match_platform"
class FixtureVariant
  include Bundler::MatchPlatform
  include Bundler::ForcePlatform
  attr_reader :platform, :forced
  def initialize(p); @platform = p; end
  def force_ruby_platform!; @forced = true; end
  def materialized_for_installation; self; end
end
Bundler.instance_variable_set(:@settings, {force_ruby_platform: true})
k = Bundler::MatchPlatform
target = Gem::Platform.new("x86_64-linux")
variants = ["ruby",target,Gem::Platform.new("arm-linux")].map { |v| FixtureVariant.new(v) }
p [:local, Bundler.local_platform, Bundler.generic_local_platform, k.generic_local_platform_is_ruby?]
p [:any, variants.map { |v| v.installable_on_platform?(target) }, variants.first.default_force_ruby_platform]
p [:all, k.select_all_platform_match(variants,target).map { |v| v.platform.to_s }]
p [:best, k.select_best_platform_match(variants,target).map { |v| v.platform.to_s }]
p [:local_best, k.select_best_local_platform_match(variants,force_ruby: true).size, variants.map(&:forced)]
