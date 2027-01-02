# targets: RBS::AST::Members::Include#to_json RBS::AST::Members::Extend#to_json RBS::AST::Members::Prepend#to_json RBS::AST::Members::InstanceVariable#to_json RBS::AST::Members::ClassVariable#to_json RBS::AST::Members::ClassInstanceVariable#to_json RBS::AST::Members::AttrReader#to_json RBS::AST::Members::AttrWriter#to_json RBS::AST::Members::AttrAccessor#to_json RBS::AST::Members::Public#to_json RBS::AST::Members::MethodDefinition#== RBS::AST::Members::MethodDefinition#annotations RBS::AST::Members::MethodDefinition#comment RBS::AST::Members::MethodDefinition#eql? RBS::AST::Members::MethodDefinition#hash RBS::AST::Members::MethodDefinition#instance? RBS::AST::Members::MethodDefinition#kind RBS::AST::Members::MethodDefinition#location RBS::AST::Members::MethodDefinition#name RBS::AST::Members::MethodDefinition#overloading RBS::AST::Members::MethodDefinition#overloading? RBS::AST::Members::MethodDefinition#overloads RBS::AST::Members::MethodDefinition#singleton? RBS::AST::Members::MethodDefinition#to_json RBS::AST::Members::MethodDefinition#update RBS::AST::Members::MethodDefinition#visibility RBS::AST::Members::Alias#== RBS::AST::Members::Alias#annotations RBS::AST::Members::Alias#comment RBS::AST::Members::Alias#eql? RBS::AST::Members::Alias#hash RBS::AST::Members::Alias#instance? RBS::AST::Members::Alias#kind RBS::AST::Members::Alias#location RBS::AST::Members::Alias#new_name RBS::AST::Members::Alias#old_name RBS::AST::Members::Alias#singleton? RBS::AST::Members::Alias#to_json RBS::AST::Members::Private#to_json RBS::AST::Members::LocationOnly#== RBS::AST::Members::LocationOnly#eql? RBS::AST::Members::LocationOnly#hash RBS::AST::Members::LocationOnly#location RBS::AST::Members::Mixin#== RBS::AST::Members::Mixin#annotations RBS::AST::Members::Mixin#args RBS::AST::Members::Mixin#comment RBS::AST::Members::Mixin#eql? RBS::AST::Members::Mixin#hash RBS::AST::Members::Mixin#location RBS::AST::Members::Mixin#name RBS::AST::Members::Var#== RBS::AST::Members::Var#comment RBS::AST::Members::Var#eql? RBS::AST::Members::Var#hash RBS::AST::Members::Var#location RBS::AST::Members::Var#name RBS::AST::Members::Var#type RBS::AST::Members::Attribute#== RBS::AST::Members::Attribute#annotations RBS::AST::Members::Attribute#comment RBS::AST::Members::Attribute#eql? RBS::AST::Members::Attribute#hash RBS::AST::Members::Attribute#ivar_name RBS::AST::Members::Attribute#kind RBS::AST::Members::Attribute#location RBS::AST::Members::Attribute#name RBS::AST::Members::Attribute#type RBS::AST::Members::Attribute#update RBS::AST::Members::Attribute#visibility RBS::AST::Members::MethodDefinition::Overload#== RBS::AST::Members::MethodDefinition::Overload#annotations RBS::AST::Members::MethodDefinition::Overload#eql? RBS::AST::Members::MethodDefinition::Overload#hash RBS::AST::Members::MethodDefinition::Overload#method_type RBS::AST::Members::MethodDefinition::Overload#sub RBS::AST::Members::MethodDefinition::Overload#to_json RBS::AST::Members::MethodDefinition::Overload#update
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

v = members[0]
p [:Include, :to_json, view(JSON.parse(v.to_json).keys.sort)]

v = members[1]
p [:Extend, :to_json, view(JSON.parse(v.to_json).keys.sort)]

v = members[2]
p [:Prepend, :to_json, view(JSON.parse(v.to_json).keys.sort)]

v = members[3]
p [:InstanceVariable, :to_json, view(JSON.parse(v.to_json).keys.sort)]

v = members[4]
p [:ClassVariable, :to_json, view(JSON.parse(v.to_json).keys.sort)]

v = members[5]
p [:ClassInstanceVariable, :to_json, view(JSON.parse(v.to_json).keys.sort)]

v = members[6]
p [:AttrReader, :to_json, view(JSON.parse(v.to_json).keys.sort)]

v = members[7]
p [:AttrWriter, :to_json, view(JSON.parse(v.to_json).keys.sort)]

v = members[8]
p [:AttrAccessor, :to_json, view(JSON.parse(v.to_json).keys.sort)]

v = members[9]
p [:Public, :to_json, view(JSON.parse(v.to_json).keys.sort)]

v = members[10]
other = members[10]
p [:MethodDefinition, :==, view([v == other, v == nil])]
p [:MethodDefinition, :annotations, view(v.annotations)]
p [:MethodDefinition, :comment, view(v.comment)]
p [:MethodDefinition, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:MethodDefinition, :hash, view(v.hash == other.hash)]
p [:MethodDefinition, :instance?, view(v.instance?)]
p [:MethodDefinition, :kind, view(v.kind)]
p [:MethodDefinition, :location, view(v.location)]
p [:MethodDefinition, :name, view(v.name)]
p [:MethodDefinition, :overloading, view(v.overloading)]
p [:MethodDefinition, :overloading?, view(v.overloading?)]
p [:MethodDefinition, :overloads, view(v.overloads)]
p [:MethodDefinition, :singleton?, view(v.singleton?)]
p [:MethodDefinition, :to_json, view(JSON.parse(v.to_json).keys.sort)]
p [:MethodDefinition, :update, view(v.update == v)]
p [:MethodDefinition, :visibility, view(v.visibility)]

v = members[11]
other = members[11]
p [:Alias, :==, view([v == other, v == nil])]
p [:Alias, :annotations, view(v.annotations)]
p [:Alias, :comment, view(v.comment)]
p [:Alias, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:Alias, :hash, view(v.hash == other.hash)]
p [:Alias, :instance?, view(v.instance?)]
p [:Alias, :kind, view(v.kind)]
p [:Alias, :location, view(v.location)]
p [:Alias, :new_name, view(v.new_name)]
p [:Alias, :old_name, view(v.old_name)]
p [:Alias, :singleton?, view(v.singleton?)]
p [:Alias, :to_json, view(JSON.parse(v.to_json).keys.sort)]

v = members[12]
p [:Private, :to_json, view(JSON.parse(v.to_json).keys.sort)]

v = members[9]
other = members[9]
p [:LocationOnly, :==, view([v == other, v == nil])]
p [:LocationOnly, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:LocationOnly, :hash, view(v.hash == other.hash)]
p [:LocationOnly, :location, view(v.location)]

v = members[0]
other = members[0]
p [:Mixin, :==, view([v == other, v == nil])]
p [:Mixin, :annotations, view(v.annotations)]
p [:Mixin, :args, view(v.args)]
p [:Mixin, :comment, view(v.comment)]
p [:Mixin, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:Mixin, :hash, view(v.hash == other.hash)]
p [:Mixin, :location, view(v.location)]
p [:Mixin, :name, view(v.name)]

v = members[3]
other = members[3]
p [:Var, :==, view([v == other, v == nil])]
p [:Var, :comment, view(v.comment)]
p [:Var, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:Var, :hash, view(v.hash == other.hash)]
p [:Var, :location, view(v.location)]
p [:Var, :name, view(v.name)]
p [:Var, :type, view(v.type)]

v = members[6]
other = members[6]
p [:Attribute, :==, view([v == other, v == nil])]
p [:Attribute, :annotations, view(v.annotations)]
p [:Attribute, :comment, view(v.comment)]
p [:Attribute, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:Attribute, :hash, view(v.hash == other.hash)]
p [:Attribute, :ivar_name, view(v.ivar_name)]
p [:Attribute, :kind, view(v.kind)]
p [:Attribute, :location, view(v.location)]
p [:Attribute, :name, view(v.name)]
p [:Attribute, :type, view(v.type)]
p [:Attribute, :update, view(v.update == v)]
p [:Attribute, :visibility, view(v.visibility)]

v = members[10].overloads.first
other = members[10].overloads.first
p [:Overload, :==, view([v == other, v == nil])]
p [:Overload, :annotations, view(v.annotations)]
p [:Overload, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:Overload, :hash, view(v.hash == other.hash)]
p [:Overload, :method_type, view(v.method_type)]
p [:Overload, :sub, view(v.sub(substitution))]
p [:Overload, :to_json, view(JSON.parse(v.to_json).keys.sort)]
p [:Overload, :update, view(v.update == v)]
