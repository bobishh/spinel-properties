# targets: Gem::Platform#== Gem::Platform#=== Gem::Platform#=~ Gem::Platform#cpu Gem::Platform#cpu= Gem::Platform#deconstruct Gem::Platform#deconstruct_keys Gem::Platform#eql? Gem::Platform#hash Gem::Platform#normalized_linux_version Gem::Platform#os Gem::Platform#os= Gem::Platform#to_a Gem::Platform#to_s Gem::Platform#version Gem::Platform#version= Gem::Platform.generic Gem::Platform.installable? Gem::Platform.local Gem::Platform.match_gem? Gem::Platform.match_spec? Gem::Platform.new Gem::Platform.platform_specificity_match Gem::Platform.sort_and_filter_best_platform_match Gem::Platform.sort_best_platform_match Gem::Platform.sort_priority
require "rubygems"
k = Gem::Platform
x = k.new("x86_64-linux-musl")
y = k.new(["x86_64", "linux", "musl"])
p [:platform, x.to_s, x.cpu, x.os, x.version, x.to_a, x.deconstruct, x.deconstruct_keys([:os]), x.normalized_linux_version]
p [:same, x == y, x.eql?(y), x.hash == y.hash, x === y, x =~ "x86_64-linux-musl"]
y.cpu = "arm"
y.os = "darwin"
y.version = nil
p [:changed, x == y, x === y, y.to_s, k.generic(y), k.local.class]
p [:rank, k.sort_priority("ruby"), k.sort_priority(x), k.platform_specificity_match(x, x), k.platform_specificity_match("ruby", x)]
a = Gem::Specification.new("fixture", "1.0")
b = Gem::Specification.new("fixture", "1.0")
b.platform = x
p [:matches, k.match_gem?("ruby", "fixture"), k.match_spec?(a), k.installable?(a)]
p [:sorted, k.sort_best_platform_match([a,b],x).map(&:full_name), k.sort_and_filter_best_platform_match([a,b],x).map(&:full_name)]
