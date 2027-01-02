# targets: Bundler::PubGrub::VersionRange.empty Bundler::PubGrub::VersionRange::Empty#select_versions Bundler::PubGrub::VersionRange#to_s Bundler::PubGrub::VersionRange#compare_version Bundler::PubGrub::VersionRange#contiguous_above? Bundler::PubGrub::VersionRange#contiguous_below? Bundler::PubGrub::VersionRange#contiguous_to? Bundler::PubGrub::VersionRange#allows_any? Bundler::PubGrub::VersionRange#include? Bundler::PubGrub::VersionRange#inspect Bundler::PubGrub::VersionRange#ranges Bundler::PubGrub::VersionRange#span Bundler::PubGrub::VersionRange#union Bundler::PubGrub::VersionRange#invert Bundler::PubGrub::VersionUnion.union Bundler::PubGrub::VersionUnion.normalize_ranges Bundler::PubGrub::VersionUnion#to_s Bundler::PubGrub::VersionUnion#ranges Bundler::PubGrub::VersionRange::Empty#== Bundler::PubGrub::VersionRange::Empty#eql? Bundler::PubGrub::VersionRange::Empty#empty? Bundler::PubGrub::VersionRange::Empty#hash Bundler::PubGrub::VersionRange::Empty#allows_all? Bundler::PubGrub::VersionRange::Empty#any? Bundler::PubGrub::VersionRange::Empty#include? Bundler::PubGrub::VersionRange::Empty#intersect Bundler::PubGrub::VersionRange::Empty#intersects? Bundler::PubGrub::VersionRange::Empty#invert Bundler::PubGrub::VersionRange::Empty#to_s Bundler::PubGrub::VersionUnion#== Bundler::PubGrub::VersionUnion#eql? Bundler::PubGrub::VersionUnion#hash Bundler::PubGrub::VersionUnion#allows_all? Bundler::PubGrub::VersionUnion#allows_any? Bundler::PubGrub::VersionUnion#any? Bundler::PubGrub::VersionUnion#empty? Bundler::PubGrub::VersionUnion#include? Bundler::PubGrub::VersionUnion#inspect Bundler::PubGrub::VersionUnion#intersect Bundler::PubGrub::VersionUnion#intersects? Bundler::PubGrub::VersionUnion#invert Bundler::PubGrub::VersionUnion#select_versions Bundler::PubGrub::VersionUnion#union Bundler::PubGrub::VersionUnion#upper_invert Bundler::PubGrub::Package#name Bundler::PubGrub::Package#to_s Bundler::PubGrub::Package#inspect Bundler::PubGrub::Package#<=> Bundler::PubGrub::Package.root Bundler::PubGrub::Package.root_version Bundler::PubGrub::VersionConstraint#difference Bundler::PubGrub::VersionConstraint#invert Bundler::PubGrub::VersionConstraint#disjoint? Bundler::PubGrub::VersionConstraint#overlap? Bundler::PubGrub::VersionConstraint#empty? Bundler::PubGrub::VersionConstraint#inspect Bundler::PubGrub::VersionConstraint#union Bundler::PubGrub::VersionConstraint.empty Bundler::PubGrub::Term#difference Bundler::PubGrub::Term#empty? Bundler::PubGrub::Term#normalized_constraint Bundler::PubGrub::Term#inspect Bundler::PubGrub::Term#inverse Bundler::PubGrub::Term#satisfies?
require "rubygems"
require "bundler/vendored_pub_grub"
pub = Bundler::PubGrub
rng = pub::VersionRange
versions = [1,2,3,4,5,6]
a = rng.new(min: 1,max: 3,include_min: true)
b = rng.new(min: 3,max: 5,include_min: true)
c = rng.new(min: 4,max: 6,include_max: true)
p [a.compare_version(2),a.contiguous_above?(b),a.contiguous_below?(b),a.contiguous_to?(b),a.allows_any?(b),a.include?(3),a.inspect,a.ranges.size,a.span(b).to_s,a.union(b).to_s,a.invert.to_s]
empty = rng.empty
p [empty == a,empty.eql?(rng.empty),empty.hash.class.name,empty.allows_all?(a),empty.any?,empty.empty?,empty.include?(4),empty.intersect(a).empty?,empty.intersects?(a),empty.invert.to_s,empty.select_versions(versions),empty.to_s]
u = pub::VersionUnion.union([c,a])
t = pub::VersionUnion.new([a,c])
p [u == t,u.eql?(t),u.hash == t.hash,u.allows_all?(b),u.allows_any?(b),u.any?,u.empty?,u.include?(5),u.inspect,u.intersect(b).to_s,u.intersects?(b),u.invert.to_s,u.ranges.size,u.select_versions(versions),u.to_s,u.union(b).to_s,u.upper_invert.to_s]
p pub::VersionUnion.normalize_ranges([a,b,c]).size
package = pub::Package.new("library")
p [package.name,package.to_s,package.inspect,package <=> pub::Package.new("util"),pub::Package.root.to_s,pub::Package.root_version]
x = pub::VersionConstraint.new(package,range: a)
y = pub::VersionConstraint.new(package,range: b)
p [x.difference(y).to_s,x.disjoint?(y),x.empty?,x.inspect,x.invert.to_s,x.overlap?(y),x.to_s,x.union(y).to_s,pub::VersionConstraint.empty(package).empty?]
m = pub::Term.new(x,true)
n = pub::Term.new(y,true)
p [m.difference(n).to_s,m.empty?,m.inspect,m.inverse.to_s,m.normalized_constraint.to_s,m.satisfies?(n),m.to_s]
