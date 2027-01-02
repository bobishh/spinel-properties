# targets: RBS::DefinitionBuilder::AncestorBuilder#env RBS::DefinitionBuilder::AncestorBuilder#fill_ancestor_source RBS::DefinitionBuilder::AncestorBuilder#instance_ancestors RBS::DefinitionBuilder::AncestorBuilder#instance_ancestors_cache RBS::DefinitionBuilder::AncestorBuilder#interface_ancestors RBS::DefinitionBuilder::AncestorBuilder#interface_ancestors_cache RBS::DefinitionBuilder::AncestorBuilder#mixin_ancestors RBS::DefinitionBuilder::AncestorBuilder#mixin_ancestors0 RBS::DefinitionBuilder::AncestorBuilder#one_instance_ancestors RBS::DefinitionBuilder::AncestorBuilder#one_instance_ancestors_cache RBS::DefinitionBuilder::AncestorBuilder#one_interface_ancestors RBS::DefinitionBuilder::AncestorBuilder#one_interface_ancestors_cache RBS::DefinitionBuilder::AncestorBuilder#one_singleton_ancestors RBS::DefinitionBuilder::AncestorBuilder#one_singleton_ancestors_cache RBS::DefinitionBuilder::AncestorBuilder#singleton_ancestors RBS::DefinitionBuilder::AncestorBuilder#singleton_ancestors_cache RBS::DefinitionBuilder::AncestorBuilder#validate_super_class! RBS::DefinitionBuilder::AncestorBuilder::OneAncestors#each_ancestor RBS::DefinitionBuilder::AncestorBuilder::OneAncestors#each_extended_interface RBS::DefinitionBuilder::AncestorBuilder::OneAncestors#each_extended_module RBS::DefinitionBuilder::AncestorBuilder::OneAncestors#each_included_interface RBS::DefinitionBuilder::AncestorBuilder::OneAncestors#each_included_module RBS::DefinitionBuilder::AncestorBuilder::OneAncestors#each_prepended_module RBS::DefinitionBuilder::AncestorBuilder::OneAncestors#each_self_type RBS::DefinitionBuilder::AncestorBuilder::OneAncestors#extended_interfaces RBS::DefinitionBuilder::AncestorBuilder::OneAncestors#extended_modules RBS::DefinitionBuilder::AncestorBuilder::OneAncestors#included_interfaces RBS::DefinitionBuilder::AncestorBuilder::OneAncestors#included_modules RBS::DefinitionBuilder::AncestorBuilder::OneAncestors#params RBS::DefinitionBuilder::AncestorBuilder::OneAncestors#prepended_modules RBS::DefinitionBuilder::AncestorBuilder::OneAncestors#self_types RBS::DefinitionBuilder::AncestorBuilder::OneAncestors#super_class RBS::DefinitionBuilder::AncestorBuilder::OneAncestors#type_name RBS::DefinitionBuilder::AncestorBuilder::OneAncestors.class_instance RBS::DefinitionBuilder::AncestorBuilder::OneAncestors.interface RBS::DefinitionBuilder::AncestorBuilder::OneAncestors.module_instance RBS::DefinitionBuilder::AncestorBuilder::OneAncestors.singleton
require "rbs"
require "json"
input = "class BasicObject\n  def initialize: () -> void\nend\nclass Object < BasicObject\nend\nclass Module < Object\nend\nclass Class < Module\n  def new: (*untyped) -> instance\nend\nclass String\nend\nclass Integer\nend\ninterface _Read[A]\n  def read: () -> A\nend\nmodule Marker\n  def tag: () -> String\nend\nclass Box[A] < Object\n  include Marker\n  @value: A\n  # Returns an element\n  %a{reader}\n  def get: () -> A\n  alias item get\n  attr_reader size: Integer\n  def self.empty: () -> bool\nend\ntype maybe[A] = A?\ntype count = Integer\nVALUE: String\n$note: String\nclass Crate = Box\nmodule Mark = Marker\n"
buf, dirs, decls = RBS::Parser.parse_signature(input)
env = RBS::Environment.new
env.add_signature(buffer: buf, directives: dirs, decls: decls)
env = env.resolve_type_names
def id(name)
  RBS::TypeName.parse(name).absolute!
end
box = id("Box")
iface = id("_Read")
marker = id("Marker")
builder = RBS::DefinitionBuilder.new(env: env)
b = builder.ancestor_builder
entry = env.class_entry(box)
b.validate_super_class!(box, entry)
one = b.one_instance_ancestors(box)
other = b.one_singleton_ancestors(box)
inf = b.one_interface_ancestors(iface)
p [:initial, b.env.equal?(env), one.type_name.to_s, one.params, one.super_class.name.to_s, other.type_name.to_s, inf.type_name.to_s]
p [:first_cache, b.one_instance_ancestors_cache.size, b.one_singleton_ancestors_cache.size, b.one_interface_ancestors_cache.size]
p [:flatten, b.instance_ancestors(box).ancestors.size, b.singleton_ancestors(box).ancestors.size, b.interface_ancestors(iface).ancestors.size]
p [:cache, b.instance_ancestors_cache.size, b.singleton_ancestors_cache.size, b.interface_ancestors_cache.size]
p [:source, b.fill_ancestor_source(one.super_class, name: id("Object"), source: :super).name.to_s]
p [:mixins, one.included_modules.size, one.included_interfaces.size, one.extended_modules, one.extended_interfaces, one.prepended_modules.size, one.self_types]
one.each_ancestor { |x| p [:ancestor, x.name.to_s] }
names = []
one.each_included_module { |x| names << x.name.to_s }
one.each_included_interface { |x| names << x.name.to_s }
one.each_prepended_module { |x| names << x.name.to_s }
other.each_extended_interface { |x| names << x.name.to_s }
other.each_extended_module { |x| names << x.name.to_s }
b.one_instance_ancestors(marker).each_self_type { |x| names << x.name.to_s }
p [:members, names]
record = RBS::DefinitionBuilder::AncestorBuilder::OneAncestors
p [:types, record.class_instance(type_name: box, params: [:A], super_class: one.super_class).params, record.singleton(type_name: box, super_class: other.super_class).type_name.to_s, record.module_instance(type_name: marker, params: []).type_name.to_s, record.interface(type_name: iface, params: [:T]).params]
includes = []
b.mixin_ancestors(entry, box, included_modules: includes, included_interfaces: [], extended_modules: [], prepended_modules: [], extended_interfaces: [])
b.mixin_ancestors0(entry.primary.decl, box, align_params: nil, included_modules: includes, included_interfaces: [], extended_modules: [], prepended_modules: [], extended_interfaces: [])
p [:included, includes.map { |m| m.name.to_s }]
