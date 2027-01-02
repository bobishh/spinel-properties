# targets: RBS::AST::Annotation#== RBS::AST::Annotation#eql? RBS::AST::Annotation#hash RBS::AST::Annotation#location RBS::AST::Annotation#string RBS::AST::Annotation#to_json RBS::AST::Comment#== RBS::AST::Comment#eql? RBS::AST::Comment#hash RBS::AST::Comment#location RBS::AST::Comment#string RBS::AST::Comment#to_json RBS::AST::TypeParam#== RBS::AST::TypeParam#default_type RBS::AST::TypeParam#eql? RBS::AST::TypeParam#hash RBS::AST::TypeParam#location RBS::AST::TypeParam#map_type RBS::AST::TypeParam#name RBS::AST::TypeParam#to_json RBS::AST::TypeParam#to_s RBS::AST::TypeParam#unchecked! RBS::AST::TypeParam#unchecked? RBS::AST::TypeParam#upper_bound RBS::AST::TypeParam#upper_bound_type RBS::AST::TypeParam#variance RBS::AST::Declarations::Class#== RBS::AST::Declarations::Class#annotations RBS::AST::Declarations::Class#comment RBS::AST::Declarations::Class#eql? RBS::AST::Declarations::Class#hash RBS::AST::Declarations::Class#location RBS::AST::Declarations::Class#members RBS::AST::Declarations::Class#name RBS::AST::Declarations::Class#super_class RBS::AST::Declarations::Class#to_json RBS::AST::Declarations::Class#type_params RBS::AST::Declarations::Class#update RBS::AST::Declarations::Module#== RBS::AST::Declarations::Module#annotations RBS::AST::Declarations::Module#comment RBS::AST::Declarations::Module#eql? RBS::AST::Declarations::Module#hash RBS::AST::Declarations::Module#location RBS::AST::Declarations::Module#members RBS::AST::Declarations::Module#name RBS::AST::Declarations::Module#self_types RBS::AST::Declarations::Module#to_json RBS::AST::Declarations::Module#type_params RBS::AST::Declarations::Module#update RBS::AST::Declarations::Interface#== RBS::AST::Declarations::Interface#annotations RBS::AST::Declarations::Interface#comment RBS::AST::Declarations::Interface#eql? RBS::AST::Declarations::Interface#hash RBS::AST::Declarations::Interface#location RBS::AST::Declarations::Interface#members RBS::AST::Declarations::Interface#name RBS::AST::Declarations::Interface#to_json RBS::AST::Declarations::Interface#type_params RBS::AST::Declarations::Interface#update RBS::AST::Declarations::TypeAlias#== RBS::AST::Declarations::TypeAlias#annotations RBS::AST::Declarations::TypeAlias#comment RBS::AST::Declarations::TypeAlias#eql? RBS::AST::Declarations::TypeAlias#hash RBS::AST::Declarations::TypeAlias#location RBS::AST::Declarations::TypeAlias#name RBS::AST::Declarations::TypeAlias#to_json RBS::AST::Declarations::TypeAlias#type RBS::AST::Declarations::TypeAlias#type_params RBS::AST::Declarations::Constant#== RBS::AST::Declarations::Constant#annotations RBS::AST::Declarations::Constant#comment RBS::AST::Declarations::Constant#eql? RBS::AST::Declarations::Constant#hash RBS::AST::Declarations::Constant#location RBS::AST::Declarations::Constant#name RBS::AST::Declarations::Constant#to_json RBS::AST::Declarations::Constant#type RBS::AST::Declarations::Global#== RBS::AST::Declarations::Global#annotations RBS::AST::Declarations::Global#comment RBS::AST::Declarations::Global#eql? RBS::AST::Declarations::Global#hash RBS::AST::Declarations::Global#location RBS::AST::Declarations::Global#name RBS::AST::Declarations::Global#to_json RBS::AST::Declarations::Global#type RBS::AST::Declarations::ClassAlias#to_json RBS::AST::Declarations::ModuleAlias#to_json RBS::AST::Declarations::AliasDecl#== RBS::AST::Declarations::AliasDecl#annotations RBS::AST::Declarations::AliasDecl#comment RBS::AST::Declarations::AliasDecl#eql? RBS::AST::Declarations::AliasDecl#hash RBS::AST::Declarations::AliasDecl#location RBS::AST::Declarations::AliasDecl#new_name RBS::AST::Declarations::AliasDecl#old_name RBS::AST::Declarations::Class::Super#== RBS::AST::Declarations::Class::Super#args RBS::AST::Declarations::Class::Super#eql? RBS::AST::Declarations::Class::Super#hash RBS::AST::Declarations::Class::Super#location RBS::AST::Declarations::Class::Super#name RBS::AST::Declarations::Class::Super#to_json RBS::AST::Declarations::Module::Self#== RBS::AST::Declarations::Module::Self#args RBS::AST::Declarations::Module::Self#eql? RBS::AST::Declarations::Module::Self#hash RBS::AST::Declarations::Module::Self#location RBS::AST::Declarations::Module::Self#name RBS::AST::Declarations::Module::Self#to_json RBS::AST::Declarations::Module::Self#to_s RBS::AST::Declarations::NestedDeclarationHelper#each_decl RBS::AST::Declarations::NestedDeclarationHelper#each_member RBS::AST::Declarations::MixinHelper#each_mixin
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

input = "# resolve-type-names: true\nuse Util::Entry as Item, Support::*\n\n# A typed box\n%a{demo class}\nclass Box[A] < Base[String]\n  include Read[A]\n  extend Build\n  prepend Label\n  @value: A\n  @@count: Integer\n  self.@name: String\n  attr_reader name: String\n  attr_writer value: A\n  attr_accessor size: Integer\n  public\n  # Compare\n  %a{checked}\n  def same?: (A other) -> bool\n  alias equal? same?\n  private\n  class Nested\n  end\nend\n\nmodule Read[T] : _View[T]\n  def get: () -> T\nend\ninterface _View[out T]\n  def get: () -> T\nend\ntype maybe[A] = A?\nVALUE: Integer\n$debug: bool\nclass Crate = Box\nmodule Look = Read\n"
buf, dirs, decls = RBS::Parser.parse_signature(input)
members = decls.first.members

substitution = RBS::Substitution.build([:A], [RBS::Parser.parse_type("String")], instance_type: RBS::Parser.parse_type("Object"))

v = decls.first.annotations.first
other = decls.first.annotations.first
p [:Annotation, :==, view([v == other, v == nil])]
p [:Annotation, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:Annotation, :hash, view(v.hash == other.hash)]
p [:Annotation, :location, view(v.location)]
p [:Annotation, :string, view(v.string)]
p [:Annotation, :to_json, view(JSON.parse(v.to_json).keys.sort)]

v = decls.first.comment
other = decls.first.comment
p [:Comment, :==, view([v == other, v == nil])]
p [:Comment, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:Comment, :hash, view(v.hash == other.hash)]
p [:Comment, :location, view(v.location)]
p [:Comment, :string, view(v.string)]
p [:Comment, :to_json, view(JSON.parse(v.to_json).keys.sort)]

v = decls.first.type_params.first
other = decls.first.type_params.first
p [:TypeParam, :==, view([v == other, v == nil])]
p [:TypeParam, :default_type, view(v.default_type)]
p [:TypeParam, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:TypeParam, :hash, view(v.hash == other.hash)]
p [:TypeParam, :location, view(v.location)]
p [:TypeParam, :map_type, view(v.map_type { |x| x.sub(substitution) })]
p [:TypeParam, :name, view(v.name)]
p [:TypeParam, :to_json, view(JSON.parse(v.to_json).keys.sort)]
p [:TypeParam, :to_s, view(v.to_s)]
p [:TypeParam, :unchecked!, view(v.unchecked!(true).unchecked?)]
p [:TypeParam, :unchecked?, view(v.unchecked?)]
p [:TypeParam, :upper_bound, view(v.upper_bound)]
p [:TypeParam, :upper_bound_type, view(v.upper_bound_type)]
p [:TypeParam, :variance, view(v.variance)]

v = decls[0]
other = decls[0]
p [:Class, :==, view([v == other, v == nil])]
p [:Class, :annotations, view(v.annotations)]
p [:Class, :comment, view(v.comment)]
p [:Class, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:Class, :hash, view(v.hash == other.hash)]
p [:Class, :location, view(v.location)]
p [:Class, :members, view(v.members)]
p [:Class, :name, view(v.name)]
p [:Class, :super_class, view(v.super_class)]
p [:Class, :to_json, view(JSON.parse(v.to_json).keys.sort)]
p [:Class, :type_params, view(v.type_params)]
p [:Class, :update, view(v.update == v)]

v = decls[1]
other = decls[1]
p [:Module, :==, view([v == other, v == nil])]
p [:Module, :annotations, view(v.annotations)]
p [:Module, :comment, view(v.comment)]
p [:Module, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:Module, :hash, view(v.hash == other.hash)]
p [:Module, :location, view(v.location)]
p [:Module, :members, view(v.members)]
p [:Module, :name, view(v.name)]
p [:Module, :self_types, view(v.self_types)]
p [:Module, :to_json, view(JSON.parse(v.to_json).keys.sort)]
p [:Module, :type_params, view(v.type_params)]
p [:Module, :update, view(v.update == v)]

v = decls[2]
other = decls[2]
p [:Interface, :==, view([v == other, v == nil])]
p [:Interface, :annotations, view(v.annotations)]
p [:Interface, :comment, view(v.comment)]
p [:Interface, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:Interface, :hash, view(v.hash == other.hash)]
p [:Interface, :location, view(v.location)]
p [:Interface, :members, view(v.members)]
p [:Interface, :name, view(v.name)]
p [:Interface, :to_json, view(JSON.parse(v.to_json).keys.sort)]
p [:Interface, :type_params, view(v.type_params)]
p [:Interface, :update, view(v.update == v)]

v = decls[3]
other = decls[3]
p [:TypeAlias, :==, view([v == other, v == nil])]
p [:TypeAlias, :annotations, view(v.annotations)]
p [:TypeAlias, :comment, view(v.comment)]
p [:TypeAlias, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:TypeAlias, :hash, view(v.hash == other.hash)]
p [:TypeAlias, :location, view(v.location)]
p [:TypeAlias, :name, view(v.name)]
p [:TypeAlias, :to_json, view(JSON.parse(v.to_json).keys.sort)]
p [:TypeAlias, :type, view(v.type)]
p [:TypeAlias, :type_params, view(v.type_params)]

v = decls[4]
other = decls[4]
p [:Constant, :==, view([v == other, v == nil])]
p [:Constant, :annotations, view(v.annotations)]
p [:Constant, :comment, view(v.comment)]
p [:Constant, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:Constant, :hash, view(v.hash == other.hash)]
p [:Constant, :location, view(v.location)]
p [:Constant, :name, view(v.name)]
p [:Constant, :to_json, view(JSON.parse(v.to_json).keys.sort)]
p [:Constant, :type, view(v.type)]

v = decls[5]
other = decls[5]
p [:Global, :==, view([v == other, v == nil])]
p [:Global, :annotations, view(v.annotations)]
p [:Global, :comment, view(v.comment)]
p [:Global, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:Global, :hash, view(v.hash == other.hash)]
p [:Global, :location, view(v.location)]
p [:Global, :name, view(v.name)]
p [:Global, :to_json, view(JSON.parse(v.to_json).keys.sort)]
p [:Global, :type, view(v.type)]

v = decls[6]
p [:ClassAlias, :to_json, view(JSON.parse(v.to_json).keys.sort)]

v = decls[7]
p [:ModuleAlias, :to_json, view(JSON.parse(v.to_json).keys.sort)]

v = decls[6]
other = decls[6]
p [:AliasDecl, :==, view([v == other, v == nil])]
p [:AliasDecl, :annotations, view(v.annotations)]
p [:AliasDecl, :comment, view(v.comment)]
p [:AliasDecl, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:AliasDecl, :hash, view(v.hash == other.hash)]
p [:AliasDecl, :location, view(v.location)]
p [:AliasDecl, :new_name, view(v.new_name)]
p [:AliasDecl, :old_name, view(v.old_name)]

v = decls[0].super_class
other = decls[0].super_class
p [:Super, :==, view([v == other, v == nil])]
p [:Super, :args, view(v.args)]
p [:Super, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:Super, :hash, view(v.hash == other.hash)]
p [:Super, :location, view(v.location)]
p [:Super, :name, view(v.name)]
p [:Super, :to_json, view(JSON.parse(v.to_json).keys.sort)]

v = decls[1].self_types.first
other = decls[1].self_types.first
p [:Self, :==, view([v == other, v == nil])]
p [:Self, :args, view(v.args)]
p [:Self, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:Self, :hash, view(v.hash == other.hash)]
p [:Self, :location, view(v.location)]
p [:Self, :name, view(v.name)]
p [:Self, :to_json, view(JSON.parse(v.to_json).keys.sort)]
p [:Self, :to_s, view(v.to_s)]

v = decls[0]
items = []
v.each_decl { |item| items << view(item) }
p [:NestedDeclarationHelper, :each_decl, view(items)]
items = []
v.each_member { |item| items << view(item) }
p [:NestedDeclarationHelper, :each_member, view(items)]

v = decls[0]
items = []
v.each_mixin { |item| items << view(item) }
p [:MixinHelper, :each_mixin, view(items)]
