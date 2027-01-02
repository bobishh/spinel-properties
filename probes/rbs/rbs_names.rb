# targets: RBS::BuiltinNames::Name#instance_type RBS::BuiltinNames::Name#instance_type? RBS::BuiltinNames::Name#name RBS::BuiltinNames::Name#singleton_type RBS::BuiltinNames::Name#singleton_type? RBS::BuiltinNames::Name#to_s RBS::BuiltinNames::Name.define RBS::Namespace#+ RBS::Namespace#== RBS::Namespace#absolute! RBS::Namespace#absolute? RBS::Namespace#append RBS::Namespace#ascend RBS::Namespace#empty? RBS::Namespace#eql? RBS::Namespace#hash RBS::Namespace#parent RBS::Namespace#path RBS::Namespace#relative! RBS::Namespace#relative? RBS::Namespace#split RBS::Namespace#to_s RBS::Namespace#to_type_name RBS::Namespace.empty RBS::Namespace.parse RBS::Namespace.root RBS::TypeName#+ RBS::TypeName#== RBS::TypeName#absolute! RBS::TypeName#absolute? RBS::TypeName#alias? RBS::TypeName#class? RBS::TypeName#eql? RBS::TypeName#hash RBS::TypeName#interface? RBS::TypeName#kind RBS::TypeName#name RBS::TypeName#namespace RBS::TypeName#relative! RBS::TypeName#split RBS::TypeName#to_json RBS::TypeName#to_namespace RBS::TypeName#to_s RBS::TypeName#with_prefix RBS::TypeName.parse
require "rbs"
require "json"
root = RBS::Namespace.root
ns = RBS::Namespace.parse("A::B::")
relative = RBS::Namespace.empty
p [:prefix, root.to_s, relative.empty?, ns.split.map(&:to_s), ns.ascend.map(&:to_s), ns.path, ns.parent.to_s]
p [:combine, (root + ns).to_s, ns.append(:C).to_s, ns.to_type_name.to_s, ns.absolute!, ns.absolute?, ns.relative?, ns.relative!.to_s].map { |x| x.is_a?(RBS::Namespace) ? x.to_s : x }
duplicate = RBS::Namespace.parse("A::B::")
p [:same, ns == duplicate, ns.eql?(duplicate), ns.hash == duplicate.hash]
["A::Box", "_View", "::item"].each do |s|
  t = RBS::TypeName.parse(s)
  copy = RBS::TypeName.parse(s)
  p [:id, t.name, t.kind, t.alias?, t.class?, t.interface?, t.namespace.to_s, t.to_s, t.to_json, t.split]
  p [:relative, t.absolute?, t.absolute!.to_s, t.relative!.to_s, t.to_namespace.to_s, t.with_prefix(ns).to_s, (t + RBS::TypeName.parse("Child")).to_s]
  p [:identity, t == copy, t.eql?(copy), t.hash == copy.hash]
end
builtin = RBS::BuiltinNames::Name.define(:Box)
inst = builtin.instance_type
sing = builtin.singleton_type
p [:builtins, builtin.name.to_s, builtin.to_s, inst.to_s, sing.to_s, builtin.instance_type?(inst), builtin.singleton_type?(sing), builtin.instance_type?(sing)]
