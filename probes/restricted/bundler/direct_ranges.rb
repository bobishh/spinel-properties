# targets: Bundler::PubGrub::VersionRange#min Bundler::PubGrub::VersionRange#max Bundler::PubGrub::VersionRange#include_min Bundler::PubGrub::VersionRange#include_max Bundler::PubGrub::VersionRange#include_min? Bundler::PubGrub::VersionRange#include_max? Bundler::PubGrub::VersionRange#== Bundler::PubGrub::VersionRange#eql? Bundler::PubGrub::VersionRange#empty? Bundler::PubGrub::VersionRange#hash Bundler::PubGrub::VersionRange#any? Bundler::PubGrub::VersionRange.any Bundler::PubGrub::VersionRange#intersect Bundler::PubGrub::VersionRange#intersects? Bundler::PubGrub::VersionRange#strictly_lower? Bundler::PubGrub::VersionRange#strictly_higher? Bundler::PubGrub::VersionRange#allows_all? Bundler::PubGrub::VersionRange#upper_invert Bundler::PubGrub::VersionRange#partition_versions Bundler::PubGrub::VersionRange#select_versions Bundler::PubGrub::Package.root? Bundler::PubGrub::VersionConstraint.exact Bundler::PubGrub::VersionConstraint#package Bundler::PubGrub::VersionConstraint#range Bundler::PubGrub::VersionConstraint#constraint_string Bundler::PubGrub::VersionConstraint#any? Bundler::PubGrub::VersionConstraint.any Bundler::PubGrub::VersionConstraint#== Bundler::PubGrub::VersionConstraint#eql? Bundler::PubGrub::VersionConstraint#hash Bundler::PubGrub::VersionConstraint#allows_all? Bundler::PubGrub::VersionConstraint#allows_any? Bundler::PubGrub::VersionConstraint#intersect Bundler::PubGrub::VersionConstraint#relation Bundler::PubGrub::VersionConstraint#subset? Bundler::PubGrub::Term#package Bundler::PubGrub::Term#constraint Bundler::PubGrub::Term#positive Bundler::PubGrub::Term#positive? Bundler::PubGrub::Term#negative? Bundler::PubGrub::Term#invert Bundler::PubGrub::Term#hash Bundler::PubGrub::Term#eql? Bundler::PubGrub::Term#intersect Bundler::PubGrub::Term#relation Bundler::PubGrub::Incompatibility#terms Bundler::PubGrub::Incompatibility#hash Bundler::PubGrub::Incompatibility#cause Bundler::PubGrub::Incompatibility#pretty_print Bundler::PubGrub::PartialSolution#derive Bundler::PubGrub::PartialSolution#unsatisfied Bundler::PubGrub::PartialSolution#relation Bundler::PubGrub::PartialSolution#satisfies? Bundler::PubGrub::PartialSolution#decide Bundler::PubGrub::PartialSolution#decisions Bundler::PubGrub::Assignment.decision
require "rubygems"
require "bundler/vendored_pub_grub"
require "pp"
pub = Bundler::PubGrub
range = pub::VersionRange
a = range.new(min: 1, max: 4, include_min: true)
b = range.new(min: 2, max: 3, include_max: true)
versions = [1,2,3,4,5]
p [a.min,a.max,a.include_min,a.include_max,a.include_min?,a.include_max?]
p [a == b,a.eql?(a),a.hash.class,a.any?,a.empty?,range.any.to_s]
p [a.intersect(b).to_s,a.intersects?(b),a.allows_all?(b),a.strictly_higher?(b),a.strictly_lower?(b),a.upper_invert.to_s]
p [a.partition_versions(versions),a.select_versions(versions)]
package = pub::Package.new("example")
p pub::Package.root?(package)
constraint = pub::VersionConstraint
x = constraint.new(package, range: a)
y = constraint.exact(package, 2)
p [x.package.to_s,x.range.to_s,x.constraint_string,x.any?,constraint.any(package).to_s]
p [x == y,x.eql?(x),x.hash.class,x.allows_all?(y),x.allows_any?(y),x.intersect(y).to_s,x.relation(y),x.subset?(y)]
m = pub::Term.new(x, true)
n = pub::Term.new(y, true)
p [m.package.to_s,m.constraint.to_s,m.positive,m.positive?,m.negative?,m.invert.to_s,m.hash.class,m.eql?(n),m.intersect(n).to_s,m.relation(n)]
failure = pub::Incompatibility.new([m],cause: pub::Incompatibility::NoVersions.new(x))
p [failure.terms.map(&:to_s),failure.hash.class,failure.cause.class]
out = +""
printer = PP.new(out)
failure.pretty_print(printer)
printer.flush
p out.include?("example")
solution = pub::PartialSolution.new
solution.derive(m,failure)
p [solution.unsatisfied.size,solution.relation(n),solution.satisfies?(m)]
solution.decide(package,2)
p solution.decisions.values
p pub::Assignment.decision(package,2,1,0).term.to_s
