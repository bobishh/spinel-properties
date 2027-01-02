# targets: RBS::Validator#absolute_type RBS::Validator#definition_builder RBS::Validator#env RBS::Validator#resolver RBS::Validator#type_alias_dependency RBS::Validator#type_alias_regularity RBS::Validator#validate_class_alias RBS::Validator#validate_method_definition RBS::Validator#validate_type RBS::Validator#validate_type_alias RBS::Validator#validate_type_params RBS::Validator#validate_variable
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
entry = env.class_entry(box)
klass = entry.primary.decl
param = klass.type_params.first
location = klass.location
member = klass.members.find { |m| m.is_a?(RBS::AST::Members::MethodDefinition) }
mixin = klass.members.first
method = builder.method_builder.build_instance(box).methods[:item]
instance = builder.build_instance(box)
alias_entry = env.class_alias_decls[id("Crate")]
diagnostic = RBS::TypeAliasRegularity::Diagnostic.new(type_name: id("maybe"), nonregular_type: RBS::Parser.parse_type("maybe[String]"))
invalid = RBS::Parser.parse_signature("class Broken < ::Marker\n  include ::Unknown\n  include ::Box\nend\nmodule Test : ::Unknown\nend").last
missing_self = invalid.last.self_types.first
bad_super = invalid.first.super_class
missing_mixin, class_mixin = invalid.first.members
ancestor = instance.ancestors.ancestors.first
validator = RBS::Validator.new(env: env)
p [:setup, validator.env.equal?(env), validator.resolver.class, validator.definition_builder.class, validator.type_alias_dependency.class, validator.type_alias_regularity.class]
t = RBS::Parser.parse_type("Box[String]")
p [:absolute, validator.absolute_type(t, context: nil) { |name| name.absolute! }.to_s]
validator.validate_type(RBS::Parser.parse_type("::Box[::String]"), context: nil)
validator.validate_type_alias(entry: env.type_alias_decls[id("maybe")]) { |type| p [:alias, type.to_s] }
validator.validate_class_alias(entry: alias_entry)
validator.validate_method_definition(member, type_name: box)
validator.validate_type_params([param], type_name: box, location: location)
validator.validate_variable(instance.instance_variables[:@value])
begin
  validator.validate_type(RBS::Parser.parse_type("::Missing"), context: nil)
  p [:invalid, :accepted]
rescue RBS::NoTypeFoundError => e
  p [:invalid, e.class]
end
