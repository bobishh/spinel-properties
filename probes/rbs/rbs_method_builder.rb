# targets: RBS::DefinitionBuilder::MethodBuilder#build_alias RBS::DefinitionBuilder::MethodBuilder#build_attribute RBS::DefinitionBuilder::MethodBuilder#build_instance RBS::DefinitionBuilder::MethodBuilder#build_interface RBS::DefinitionBuilder::MethodBuilder#build_method RBS::DefinitionBuilder::MethodBuilder#build_singleton RBS::DefinitionBuilder::MethodBuilder#each_member_with_accessibility RBS::DefinitionBuilder::MethodBuilder#env RBS::DefinitionBuilder::MethodBuilder#instance_methods RBS::DefinitionBuilder::MethodBuilder#interface_methods RBS::DefinitionBuilder::MethodBuilder#singleton_methods RBS::DefinitionBuilder::MethodBuilder#update RBS::DefinitionBuilder::MethodBuilder::Methods#each RBS::DefinitionBuilder::MethodBuilder::Methods#methods RBS::DefinitionBuilder::MethodBuilder::Methods#type RBS::DefinitionBuilder::MethodBuilder::Methods#validate! RBS::DefinitionBuilder::MethodBuilder::Methods::Definition#accessibility RBS::DefinitionBuilder::MethodBuilder::Methods::Definition#original RBS::DefinitionBuilder::MethodBuilder::Methods::Definition.empty RBS::DefinitionBuilder::MethodBuilder::Methods::Sorter#methods RBS::DefinitionBuilder::MethodBuilder::Methods::Sorter#tsort_each_child RBS::DefinitionBuilder::MethodBuilder::Methods::Sorter#tsort_each_node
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
b = builder.method_builder
inst = b.build_instance(box)
p [:methods, inst.type.to_s, inst.methods.keys, b.build_interface(iface).methods.keys, b.build_singleton(box).methods.keys]
p [:cache, b.env.equal?(env), b.instance_methods.size, b.interface_methods.size, b.singleton_methods.size, b.update(env: env, except: [box]).instance_methods.key?(box)]
p [:validate, inst.validate!.equal?(inst), inst.each.map(&:name)]
first = inst.methods[:get]
p [:definition, first.original.name, first.accessibility, RBS::DefinitionBuilder::MethodBuilder::Methods::Definition.empty(name: :idle, type: inst.type).original]
sorter = RBS::DefinitionBuilder::MethodBuilder::Methods::Sorter.new(inst.methods)
nodes = []
sorter.tsort_each_node { |n| nodes << n.name }
sorter.tsort_each_child(inst.methods[:item]) { |n| nodes << n.name }
p [:sorted, nodes, sorter.methods.size]
members = env.class_entry(box).primary.decl.members
table = RBS::DefinitionBuilder::MethodBuilder::Methods.new(type: inst.type)
b.each_member_with_accessibility(members) do |member, access|
  case member
  when RBS::AST::Members::Alias
    b.build_alias(table, inst.type, member: member)
  when RBS::AST::Members::AttrReader
    b.build_attribute(table, inst.type, member: member, accessibility: access)
  when RBS::AST::Members::MethodDefinition
    b.build_method(table, inst.type, member: member, accessibility: access)
  end
end
p [:table, table.methods.keys]
