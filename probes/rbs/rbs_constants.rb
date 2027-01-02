# targets: RBS::Constant#== RBS::Constant#entry RBS::Constant#eql? RBS::Constant#hash RBS::Constant#name RBS::Constant#type RBS::Resolver::ConstantResolver#builder RBS::Resolver::ConstantResolver#child_constants_cache RBS::Resolver::ConstantResolver#children RBS::Resolver::ConstantResolver#constants RBS::Resolver::ConstantResolver#constants_from_ancestors RBS::Resolver::ConstantResolver#constants_from_context RBS::Resolver::ConstantResolver#constants_itself RBS::Resolver::ConstantResolver#context_constants_cache RBS::Resolver::ConstantResolver#load_child_constants RBS::Resolver::ConstantResolver#load_context_constants RBS::Resolver::ConstantResolver#resolve RBS::Resolver::ConstantResolver#resolve_child RBS::Resolver::ConstantResolver#table RBS::Resolver::ConstantResolver::Table#children RBS::Resolver::ConstantResolver::Table#children_table RBS::Resolver::ConstantResolver::Table#constant RBS::Resolver::ConstantResolver::Table#constant_of_constant RBS::Resolver::ConstantResolver::Table#constant_of_module RBS::Resolver::ConstantResolver::Table#constants_table RBS::Resolver::ConstantResolver::Table#toplevel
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
resolver = RBS::Resolver::ConstantResolver.new(builder: builder)
table = resolver.table
p [:index, resolver.builder.equal?(builder), table.children_table.size, table.constants_table.size, table.toplevel.keys, table.children(box).keys]
constant = table.constant(box)
copy = table.constant_of_module(box, env.class_entry(box))
value = table.constant_of_constant(id("VALUE"), env.constant_entry(id("VALUE")))
p [:constant, constant.name.to_s, constant.type.to_s, constant.entry.class, value.type.to_s, constant == copy, constant.eql?(copy), constant.hash == copy.hash]
context = [nil, box]
p [:lookup, resolver.resolve(:VALUE, context: context).name.to_s, resolver.resolve_child(box, :Unknown), resolver.constants(context).size, resolver.children(box).size]
resolver.load_context_constants(context)
resolver.load_child_constants(box)
constants = {}
resolver.constants_from_context(context, constants: constants)
resolver.constants_from_ancestors(box, constants: constants)
resolver.constants_itself(context, constants: constants)
p [:cache, resolver.context_constants_cache.size, resolver.child_constants_cache.size, constants.keys]
