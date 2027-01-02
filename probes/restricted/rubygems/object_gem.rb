# targets: Gem::Specification::DateLike.=== Gem::Requirement::SOURCE_SET_REQUIREMENT.for_lockfile Gem::Requirement::SOURCE_SET_REQUIREMENT.for_lockfile= Gem::Specification::NOT_FOUND.this Gem::Specification::NOT_FOUND.this= Gem::Specification::NOT_FOUND.to_spec Gem::Specification::NOT_FOUND.to_spec=
require "rubygems"
require "date"
matcher = Gem::Specification::DateLike
p [matcher.===(Date.new(2020, 2, 29)), matcher.===("2020-02-29")]
source = Gem::Requirement::SOURCE_SET_REQUIREMENT
missing = Gem::Specification::NOT_FOUND
saved = [source.for_lockfile, missing.this, missing.to_spec]
p saved
begin
  source.for_lockfile = "fixture"
  missing.this = :marker
  missing.to_spec = "stub"
  p [source.for_lockfile, missing.this, missing.to_spec]
ensure
  source.for_lockfile, missing.this, missing.to_spec = saved
end
p [source.for_lockfile, missing.this, missing.to_spec]
