# targets: RBS::DefinitionBuilder#ancestor_builder RBS::DefinitionBuilder#build_instance RBS::DefinitionBuilder#build_interface RBS::DefinitionBuilder#build_singleton RBS::DefinitionBuilder#build_singleton0 RBS::DefinitionBuilder#ensure_namespace! RBS::DefinitionBuilder#env RBS::DefinitionBuilder#expand_alias RBS::DefinitionBuilder#expand_alias1 RBS::DefinitionBuilder#expand_alias2 RBS::DefinitionBuilder#instance_cache RBS::DefinitionBuilder#interface_cache RBS::DefinitionBuilder#interface_methods RBS::DefinitionBuilder#method_builder RBS::DefinitionBuilder#singleton0_cache RBS::DefinitionBuilder#singleton_cache RBS::DefinitionBuilder#tapp_subst RBS::DefinitionBuilder#try_cache RBS::DefinitionBuilder#update RBS::DefinitionBuilder#validate_type_name RBS::DefinitionBuilder#validate_type_params RBS::DefinitionBuilder#validate_type_presence RBS::DefinitionBuilder#validate_variable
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
instance = builder.build_instance(box)
sig = builder.build_interface(iface)
base = builder.build_singleton0(box)
full = builder.build_singleton(box)
p [:members, instance.methods.keys, sig.methods.keys, base.methods.keys, full.methods.keys]
methods = builder.method_builder.build_instance(box)
anc = builder.ancestor_builder.one_instance_ancestors(box)
builder.validate_type_params(instance, methods: methods, ancestors: anc)
builder.validate_variable(instance.instance_variables[:@value])
builder.ensure_namespace!(box.namespace, location: nil)
arg = RBS::Parser.parse_type("::String")
builder.validate_type_name(box, nil)
builder.validate_type_presence(arg)
p [:names, builder.env.equal?(env), builder.tapp_subst(box, [arg]).mapping.keys, builder.interface_methods([]).size]
p [:aliases, builder.expand_alias(id("count")).to_s, builder.expand_alias1(id("maybe")).to_s, builder.expand_alias2(id("maybe"), [arg]).to_s]
p [:cached, builder.try_cache(box, cache: builder.instance_cache) { nil }.equal?(instance), builder.interface_cache.size, builder.singleton0_cache.size, builder.singleton_cache.size]
updated = builder.update(env: env, except: [box], ancestor_builder: builder.ancestor_builder)
p [:update, updated.instance_cache.key?(box), builder.instance_cache.key?(box)]
