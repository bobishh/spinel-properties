# targets: Gem::NameTuple#<=> Gem::NameTuple#== Gem::NameTuple#deconstruct Gem::NameTuple#deconstruct_keys Gem::NameTuple#eql? Gem::NameTuple#full_name Gem::NameTuple#hash Gem::NameTuple#inspect Gem::NameTuple#lock_name Gem::NameTuple#match_platform? Gem::NameTuple#name Gem::NameTuple#platform Gem::NameTuple#prerelease? Gem::NameTuple#spec_name Gem::NameTuple#to_a Gem::NameTuple#to_s Gem::NameTuple#version Gem::NameTuple.from_list Gem::NameTuple.null Gem::NameTuple.to_basic
require "bundler"
v = Gem::Version.new("1.2.pre")
k = Gem::NameTuple
a,b = k.from_list([["sample",v,"ruby"],["sample",v,"arm-linux"]])
p [:empty, k.null.name, k.null.version.to_s, k.null.platform]
p [:identity, a.name, a.version.to_s, a.platform, a.full_name, a.spec_name, a.lock_name, a.prerelease?, a.match_platform?]
p [:shape, a.to_a, b.deconstruct, b.deconstruct_keys(nil), k.to_basic([a,b])]
p [:compare, a <=> b, a == b, a.eql?(a.dup), a.hash == a.dup.hash, a.inspect, a.to_s]
