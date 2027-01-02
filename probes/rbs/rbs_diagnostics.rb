# targets: RBS::SuperclassMismatchError#entry RBS::SuperclassMismatchError#name RBS::UnknownMethodAliasError#aliased_name RBS::UnknownMethodAliasError#location RBS::UnknownMethodAliasError#original_name RBS::UnknownMethodAliasError#type_name RBS::DuplicatedDeclarationError#decls RBS::DuplicatedDeclarationError#name RBS::GenericParameterMismatchError#decl RBS::GenericParameterMismatchError#name RBS::DuplicatedMethodDefinitionError#location RBS::DuplicatedMethodDefinitionError#members RBS::DuplicatedMethodDefinitionError#method_name RBS::DuplicatedMethodDefinitionError#other_locations RBS::DuplicatedMethodDefinitionError#qualified_method_name RBS::DuplicatedMethodDefinitionError#type RBS::DuplicatedMethodDefinitionError#type_name RBS::DuplicatedInterfaceMethodDefinitionError#location RBS::DuplicatedInterfaceMethodDefinitionError#member RBS::DuplicatedInterfaceMethodDefinitionError#method_name RBS::DuplicatedInterfaceMethodDefinitionError#qualified_method_name RBS::DuplicatedInterfaceMethodDefinitionError#type RBS::DuplicatedInterfaceMethodDefinitionError#type_name RBS::InvalidOverloadMethodError#kind RBS::InvalidOverloadMethodError#location RBS::InvalidOverloadMethodError#members RBS::InvalidOverloadMethodError#method_name RBS::InvalidOverloadMethodError#type_name RBS::InstanceVariableDuplicationError#kind RBS::ClassInstanceVariableDuplicationError#kind RBS::InvalidVarianceAnnotationError#location RBS::InvalidVarianceAnnotationError#param RBS::InvalidVarianceAnnotationError#type_name RBS::RecursiveAliasDefinitionError#defs RBS::RecursiveAliasDefinitionError#location RBS::RecursiveAliasDefinitionError#type RBS::RecursiveTypeAliasError#alias_names RBS::RecursiveTypeAliasError#location RBS::RecursiveTypeAliasError#name RBS::NonregularTypeAliasError#diagnostic RBS::NonregularTypeAliasError#location RBS::CyclicTypeParameterBound#location RBS::CyclicTypeParameterBound#method_name RBS::CyclicTypeParameterBound#params RBS::CyclicTypeParameterBound#type_name RBS::CyclicClassAliasDefinitionError#alias_entry RBS::CyclicClassAliasDefinitionError#location RBS::InconsistentClassModuleAliasError#alias_entry RBS::InconsistentClassModuleAliasError#location RBS::WillSyntaxError#location RBS::EnvironmentLoader::UnknownLibraryError#library RBS::VariableDuplicationError#location RBS::VariableDuplicationError#type_name RBS::VariableDuplicationError#variable_name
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

substitution = RBS::Substitution.build([:A], [RBS::Parser.parse_type("String")], instance_type: RBS::Parser.parse_type("Object"))

v = RBS::SuperclassMismatchError.new(name: box, entry: entry)
p [:SuperclassMismatchError, :entry, view(v.entry)]
p [:SuperclassMismatchError, :name, view(v.name)]

v = RBS::UnknownMethodAliasError.new(type_name: box, original_name: :missing, aliased_name: :item, location: location)
p [:UnknownMethodAliasError, :aliased_name, view(v.aliased_name)]
p [:UnknownMethodAliasError, :location, view(v.location)]
p [:UnknownMethodAliasError, :original_name, view(v.original_name)]
p [:UnknownMethodAliasError, :type_name, view(v.type_name)]

v = RBS::DuplicatedDeclarationError.new(box, klass, klass)
p [:DuplicatedDeclarationError, :decls, view(v.decls)]
p [:DuplicatedDeclarationError, :name, view(v.name)]

v = RBS::GenericParameterMismatchError.new(name: box, decl: klass)
p [:GenericParameterMismatchError, :decl, view(v.decl)]
p [:GenericParameterMismatchError, :name, view(v.name)]

v = RBS::DuplicatedMethodDefinitionError.new(type: instance.self_type, method_name: :get, members: [member, member])
p [:DuplicatedMethodDefinitionError, :location, view(v.location)]
p [:DuplicatedMethodDefinitionError, :members, view(v.members)]
p [:DuplicatedMethodDefinitionError, :method_name, view(v.method_name)]
p [:DuplicatedMethodDefinitionError, :other_locations, view(v.other_locations)]
p [:DuplicatedMethodDefinitionError, :qualified_method_name, view(v.qualified_method_name)]
p [:DuplicatedMethodDefinitionError, :type, view(v.type)]
p [:DuplicatedMethodDefinitionError, :type_name, view(v.type_name)]

v = RBS::DuplicatedInterfaceMethodDefinitionError.new(type: builder.build_interface(iface).self_type, method_name: :read, member: env.interface_decls[iface].decl.members.first)
p [:DuplicatedInterfaceMethodDefinitionError, :location, view(v.location)]
p [:DuplicatedInterfaceMethodDefinitionError, :member, view(v.member)]
p [:DuplicatedInterfaceMethodDefinitionError, :method_name, view(v.method_name)]
p [:DuplicatedInterfaceMethodDefinitionError, :qualified_method_name, view(v.qualified_method_name)]
p [:DuplicatedInterfaceMethodDefinitionError, :type, view(v.type)]
p [:DuplicatedInterfaceMethodDefinitionError, :type_name, view(v.type_name)]

v = RBS::InvalidOverloadMethodError.new(type_name: box, method_name: :get, kind: :instance, members: [member])
p [:InvalidOverloadMethodError, :kind, view(v.kind)]
p [:InvalidOverloadMethodError, :location, view(v.location)]
p [:InvalidOverloadMethodError, :members, view(v.members)]
p [:InvalidOverloadMethodError, :method_name, view(v.method_name)]
p [:InvalidOverloadMethodError, :type_name, view(v.type_name)]

v = RBS::InstanceVariableDuplicationError.new(type_name: box, variable_name: :@value, location: location)
p [:InstanceVariableDuplicationError, :kind, view(v.kind)]

v = RBS::ClassInstanceVariableDuplicationError.new(type_name: box, variable_name: :@value, location: location)
p [:ClassInstanceVariableDuplicationError, :kind, view(v.kind)]

v = RBS::InvalidVarianceAnnotationError.new(type_name: box, param: param, location: location)
p [:InvalidVarianceAnnotationError, :location, view(v.location)]
p [:InvalidVarianceAnnotationError, :param, view(v.param)]
p [:InvalidVarianceAnnotationError, :type_name, view(v.type_name)]

v = RBS::RecursiveAliasDefinitionError.new(type: instance.self_type, defs: [method])
p [:RecursiveAliasDefinitionError, :defs, view(v.defs)]
p [:RecursiveAliasDefinitionError, :location, view(v.location)]
p [:RecursiveAliasDefinitionError, :type, view(v.type)]

v = RBS::RecursiveTypeAliasError.new(alias_names: [id('maybe'), id('maybe')], location: location)
p [:RecursiveTypeAliasError, :alias_names, view(v.alias_names)]
p [:RecursiveTypeAliasError, :location, view(v.location)]
p [:RecursiveTypeAliasError, :name, view(v.name)]

v = RBS::NonregularTypeAliasError.new(diagnostic: diagnostic, location: location)
p [:NonregularTypeAliasError, :diagnostic, view(v.diagnostic)]
p [:NonregularTypeAliasError, :location, view(v.location)]

v = RBS::CyclicTypeParameterBound.new(type_name: box, method_name: :get, params: [param], location: location)
p [:CyclicTypeParameterBound, :location, view(v.location)]
p [:CyclicTypeParameterBound, :method_name, view(v.method_name)]
p [:CyclicTypeParameterBound, :params, view(v.params)]
p [:CyclicTypeParameterBound, :type_name, view(v.type_name)]

v = RBS::CyclicClassAliasDefinitionError.new(alias_entry)
p [:CyclicClassAliasDefinitionError, :alias_entry, view(v.alias_entry)]
p [:CyclicClassAliasDefinitionError, :location, view(v.location)]

v = RBS::InconsistentClassModuleAliasError.new(alias_entry)
p [:InconsistentClassModuleAliasError, :alias_entry, view(v.alias_entry)]
p [:InconsistentClassModuleAliasError, :location, view(v.location)]

v = RBS::WillSyntaxError.new('bad type', location: location)
p [:WillSyntaxError, :location, view(v.location)]

v = RBS::EnvironmentLoader::UnknownLibraryError.new(lib: RBS::EnvironmentLoader::Library.new(name: 'absent', version: nil))
p [:UnknownLibraryError, :library, view(v.library)]

v = RBS::InstanceVariableDuplicationError.new(type_name: box, variable_name: :@value, location: location)
p [:VariableDuplicationError, :location, view(v.location)]
p [:VariableDuplicationError, :type_name, view(v.type_name)]
p [:VariableDuplicationError, :variable_name, view(v.variable_name)]
