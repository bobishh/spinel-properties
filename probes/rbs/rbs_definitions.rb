# targets: RBS::Definition#ancestors RBS::Definition#class? RBS::Definition#class_type? RBS::Definition#class_variables RBS::Definition#each_type RBS::Definition#entry RBS::Definition#instance_type? RBS::Definition#instance_variables RBS::Definition#interface? RBS::Definition#interface_type? RBS::Definition#map_method_type RBS::Definition#methods RBS::Definition#module? RBS::Definition#self_type RBS::Definition#sub RBS::Definition#type_name RBS::Definition#type_params RBS::Definition#type_params_decl RBS::Definition::Method#== RBS::Definition::Method#accessibility RBS::Definition::Method#alias_member RBS::Definition::Method#alias_of RBS::Definition::Method#annotations RBS::Definition::Method#comments RBS::Definition::Method#defined_in RBS::Definition::Method#defs RBS::Definition::Method#eql? RBS::Definition::Method#extra_annotations RBS::Definition::Method#hash RBS::Definition::Method#implemented_in RBS::Definition::Method#map_method_type RBS::Definition::Method#map_type RBS::Definition::Method#map_type_bound RBS::Definition::Method#members RBS::Definition::Method#method_types RBS::Definition::Method#private? RBS::Definition::Method#public? RBS::Definition::Method#sub RBS::Definition::Method#super_method RBS::Definition::Method#update RBS::Definition::Method::TypeDef#== RBS::Definition::Method::TypeDef#annotations RBS::Definition::Method::TypeDef#comment RBS::Definition::Method::TypeDef#defined_in RBS::Definition::Method::TypeDef#each_annotation RBS::Definition::Method::TypeDef#eql? RBS::Definition::Method::TypeDef#hash RBS::Definition::Method::TypeDef#implemented_in RBS::Definition::Method::TypeDef#member RBS::Definition::Method::TypeDef#member_annotations RBS::Definition::Method::TypeDef#overload? RBS::Definition::Method::TypeDef#overload_annotations RBS::Definition::Method::TypeDef#type RBS::Definition::Method::TypeDef#update RBS::Definition::Variable#declared_in RBS::Definition::Variable#parent_variable RBS::Definition::Variable#source RBS::Definition::Variable#sub RBS::Definition::Variable#type RBS::Definition::Ancestor::Instance#== RBS::Definition::Ancestor::Instance#args RBS::Definition::Ancestor::Instance#eql? RBS::Definition::Ancestor::Instance#hash RBS::Definition::Ancestor::Instance#name RBS::Definition::Ancestor::Instance#source RBS::Definition::Ancestor::Singleton#== RBS::Definition::Ancestor::Singleton#eql? RBS::Definition::Ancestor::Singleton#hash RBS::Definition::Ancestor::Singleton#name RBS::Definition::InstanceAncestors#ancestors RBS::Definition::InstanceAncestors#apply RBS::Definition::InstanceAncestors#params RBS::Definition::InstanceAncestors#type_name RBS::Definition::SingletonAncestors#ancestors RBS::Definition::SingletonAncestors#type_name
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
instance = builder.build_instance(box)
singleton = builder.build_singleton(box)

substitution = RBS::Substitution.build([:A], [RBS::Parser.parse_type("String")], instance_type: RBS::Parser.parse_type("Object"))

v = instance
p [:Definition, :ancestors, view(v.ancestors)]
p [:Definition, :class?, view(v.class?)]
p [:Definition, :class_type?, view(v.class_type?)]
p [:Definition, :class_variables, view(v.class_variables)]
items = []
v.each_type { |item| items << view(item) }
p [:Definition, :each_type, view(items)]
p [:Definition, :entry, view(v.entry)]
p [:Definition, :instance_type?, view(v.instance_type?)]
p [:Definition, :instance_variables, view(v.instance_variables)]
p [:Definition, :interface?, view(v.interface?)]
p [:Definition, :interface_type?, view(v.interface_type?)]
p [:Definition, :map_method_type, view(v.map_method_type { |x| x.sub(substitution) })]
p [:Definition, :methods, view(v.methods)]
p [:Definition, :module?, view(v.module?)]
p [:Definition, :self_type, view(v.self_type)]
p [:Definition, :sub, view(v.sub(substitution))]
p [:Definition, :type_name, view(v.type_name)]
p [:Definition, :type_params, view(v.type_params)]
p [:Definition, :type_params_decl, view(v.type_params_decl)]

v = instance.methods[:get]
other = instance.methods[:get]
p [:Method, :==, view([v == other, v == nil])]
p [:Method, :accessibility, view(v.accessibility)]
p [:Method, :alias_member, view(v.alias_member)]
p [:Method, :alias_of, view(v.alias_of)]
p [:Method, :annotations, view(v.annotations)]
p [:Method, :comments, view(v.comments)]
p [:Method, :defined_in, view(v.defined_in)]
p [:Method, :defs, view(v.defs)]
p [:Method, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:Method, :extra_annotations, view(v.extra_annotations)]
p [:Method, :hash, view(v.hash == other.hash)]
p [:Method, :implemented_in, view(v.implemented_in)]
p [:Method, :map_method_type, view(v.map_method_type { |x| x.sub(substitution) })]
p [:Method, :map_type, view(v.map_type { |x| x.sub(substitution) })]
p [:Method, :map_type_bound, view(v.map_type_bound { |x| x.sub(substitution) })]
p [:Method, :members, view(v.members)]
p [:Method, :method_types, view(v.method_types)]
p [:Method, :private?, view(v.private?)]
p [:Method, :public?, view(v.public?)]
p [:Method, :sub, view(v.sub(substitution))]
p [:Method, :super_method, view(v.super_method)]
p [:Method, :update, view(v.update == v)]

v = instance.methods[:get].defs.first
other = instance.methods[:get].defs.first
p [:TypeDef, :==, view([v == other, v == nil])]
p [:TypeDef, :annotations, view(v.annotations)]
p [:TypeDef, :comment, view(v.comment)]
p [:TypeDef, :defined_in, view(v.defined_in)]
items = []
v.each_annotation { |item| items << view(item) }
p [:TypeDef, :each_annotation, view(items)]
p [:TypeDef, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:TypeDef, :hash, view(v.hash == other.hash)]
p [:TypeDef, :implemented_in, view(v.implemented_in)]
p [:TypeDef, :member, view(v.member)]
p [:TypeDef, :member_annotations, view(v.member_annotations)]
p [:TypeDef, :overload?, view(v.overload?)]
p [:TypeDef, :overload_annotations, view(v.overload_annotations)]
p [:TypeDef, :type, view(v.type)]
p [:TypeDef, :update, view(v.update == v)]

v = instance.instance_variables[:@value]
p [:Variable, :declared_in, view(v.declared_in)]
p [:Variable, :parent_variable, view(v.parent_variable)]
p [:Variable, :source, view(v.source)]
p [:Variable, :sub, view(v.sub(substitution))]
p [:Variable, :type, view(v.type)]

v = instance.ancestors.ancestors.first
other = instance.ancestors.ancestors.first
p [:Instance, :==, view([v == other, v == nil])]
p [:Instance, :args, view(v.args)]
p [:Instance, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:Instance, :hash, view(v.hash == other.hash)]
p [:Instance, :name, view(v.name)]
p [:Instance, :source, view(v.source)]

v = singleton.ancestors.ancestors.first
other = singleton.ancestors.ancestors.first
p [:Singleton, :==, view([v == other, v == nil])]
p [:Singleton, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:Singleton, :hash, view(v.hash == other.hash)]
p [:Singleton, :name, view(v.name)]

v = instance.ancestors
p [:InstanceAncestors, :ancestors, view(v.ancestors)]
p [:InstanceAncestors, :apply, view(v.apply([RBS::Parser.parse_type('String')], env: env, location: nil))]
p [:InstanceAncestors, :params, view(v.params)]
p [:InstanceAncestors, :type_name, view(v.type_name)]

v = singleton.ancestors
p [:SingletonAncestors, :ancestors, view(v.ancestors)]
p [:SingletonAncestors, :type_name, view(v.type_name)]
