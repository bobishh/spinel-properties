# targets: RBS::InheritModuleError#location RBS::InheritModuleError#super_decl RBS::InheritModuleError.check! RBS::InvalidTypeApplicationError#args RBS::InvalidTypeApplicationError#location RBS::InvalidTypeApplicationError#params RBS::InvalidTypeApplicationError#type_name RBS::InvalidTypeApplicationError#type_params RBS::InvalidTypeApplicationError.check! RBS::InvalidTypeApplicationError.check2! RBS::MixinClassError#location RBS::MixinClassError#member RBS::MixinClassError#type_name RBS::MixinClassError.check! RBS::NoMixinFoundError#location RBS::NoMixinFoundError#member RBS::NoMixinFoundError#type_name RBS::NoMixinFoundError.check! RBS::NoSelfTypeFoundError#location RBS::NoSelfTypeFoundError#type_name RBS::NoSelfTypeFoundError.check! RBS::NoSuperclassFoundError#location RBS::NoSuperclassFoundError#type_name RBS::NoSuperclassFoundError.check! RBS::NoTypeFoundError#location RBS::NoTypeFoundError#type_name RBS::NoTypeFoundError.check! RBS::RecursiveAncestorError#ancestors RBS::RecursiveAncestorError#location RBS::RecursiveAncestorError.check! RBS::TypeParamDefaultReferenceError#location RBS::TypeParamDefaultReferenceError#type_param RBS::TypeParamDefaultReferenceError.check!
require "rbs"
require "json"
def view(x)
  case x
  when nil, true, false, Numeric, Symbol, String
    x
  when Array
    x.map { |item| view(item) }
  when Hash
    x.map { |k,v| [view(k), view(v)] }
  when Set
    x.map { |item| view(item) }.sort_by(&:to_s)
  when RBS::Location
    [x.start_pos, x.end_pos, x.source]
  when RBS::Types::Function, RBS::Types::UntypedFunction
    [x.param_to_s, x.return_to_s]
  when RBS::Types::Block
    [x.required, view(x.type)]
  when RBS::TypeName, RBS::Namespace, RBS::MethodType, RBS::AST::TypeParam
    x.to_s
  else
    if x.class.name.start_with?("RBS::Types::")
      x.to_s
    elsif x.respond_to?(:location) && x.location
      [x.class.name, x.location.source]
    elsif x.respond_to?(:name)
      [x.class.name, view(x.name)]
    else
      x.class.name
    end
  end
end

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

begin
  RBS::InvalidTypeApplicationError.check!(type_name: box, args: [], params: [param], location: location)
  p [:accepted, :InvalidTypeApplicationError]
rescue RBS::InvalidTypeApplicationError => e
  p [:rejected, e.class, view(e.args), view(e.location), view(e.params), view(e.type_name), view(e.type_params)]
end
begin
  RBS::InvalidTypeApplicationError.check2!(type_name: box, args: [], env: env, location: location)
  p [:accepted, :InvalidTypeApplicationError]
rescue RBS::InvalidTypeApplicationError => e
  p [:rejected, e.class, view(e.args), view(e.location), view(e.params), view(e.type_name), view(e.type_params)]
end
begin
  RBS::NoTypeFoundError.check!(id('Unknown'), env: env, location: location)
  p [:accepted, :NoTypeFoundError]
rescue RBS::NoTypeFoundError => e
  p [:rejected, e.class, view(e.location), view(e.type_name)]
end
begin
  RBS::NoSuperclassFoundError.check!(id('Unknown'), env: env, location: location)
  p [:accepted, :NoSuperclassFoundError]
rescue RBS::NoSuperclassFoundError => e
  p [:rejected, e.class, view(e.location), view(e.type_name)]
end
begin
  RBS::NoSelfTypeFoundError.check!(missing_self, env: env)
  p [:accepted, :NoSelfTypeFoundError]
rescue RBS::NoSelfTypeFoundError => e
  p [:rejected, e.class, view(e.location), view(e.type_name)]
end
begin
  RBS::NoMixinFoundError.check!(id('Unknown'), env: env, member: missing_mixin)
  p [:accepted, :NoMixinFoundError]
rescue RBS::NoMixinFoundError => e
  p [:rejected, e.class, view(e.location), view(e.member), view(e.type_name)]
end
begin
  RBS::MixinClassError.check!(type_name: box, env: env, member: class_mixin)
  p [:accepted, :MixinClassError]
rescue RBS::MixinClassError => e
  p [:rejected, e.class, view(e.location), view(e.member), view(e.type_name)]
end
begin
  RBS::InheritModuleError.check!(bad_super, env: env)
  p [:accepted, :InheritModuleError]
rescue RBS::InheritModuleError => e
  p [:rejected, e.class, view(e.location), view(e.super_decl)]
end
begin
  RBS::RecursiveAncestorError.check!(ancestor, ancestors: [ancestor], location: location)
  p [:accepted, :RecursiveAncestorError]
rescue RBS::RecursiveAncestorError => e
  p [:rejected, e.class, view(e.ancestors), view(e.location)]
end
begin
  RBS::TypeParamDefaultReferenceError.check!(RBS::Parser.parse_type_params('[A = String, B = A]'))
  p [:accepted, :TypeParamDefaultReferenceError]
rescue RBS::TypeParamDefaultReferenceError => e
  p [:rejected, e.class, view(e.location), view(e.type_param)]
end
