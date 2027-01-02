# targets: RBS::Types::Bases::Any#to_s RBS::Types::Bases::Base#== RBS::Types::Bases::Base#eql? RBS::Types::Bases::Base#has_classish_type? RBS::Types::Bases::Base#has_self_type? RBS::Types::Bases::Base#hash RBS::Types::Bases::Base#location RBS::Types::Bases::Base#to_json RBS::Types::Bases::Base#to_s RBS::Types::Bases::Base#with_nonreturn_void? RBS::Types::Bases::Instance#sub RBS::Types::EmptyEachType#each_type RBS::Types::EmptyEachType#map_type RBS::Types::NoFreeVariables#free_variables RBS::Types::NoSubst#sub RBS::Types::NoTypeName#map_type_name RBS::Types::Variable#== RBS::Types::Variable#eql? RBS::Types::Variable#free_variables RBS::Types::Variable#has_classish_type? RBS::Types::Variable#has_self_type? RBS::Types::Variable#hash RBS::Types::Variable#location RBS::Types::Variable#name RBS::Types::Variable#sub RBS::Types::Variable#to_json RBS::Types::Variable#to_s RBS::Types::Variable#with_nonreturn_void? RBS::Types::Literal#== RBS::Types::Literal#eql? RBS::Types::Literal#has_classish_type? RBS::Types::Literal#has_self_type? RBS::Types::Literal#hash RBS::Types::Literal#literal RBS::Types::Literal#location RBS::Types::Literal#to_json RBS::Types::Literal#to_s RBS::Types::Literal#with_nonreturn_void?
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

def type(text)
  RBS::Parser.parse_type(text, variables: [:A], require_eof: true)
end

substitution = RBS::Substitution.build([:A], [RBS::Parser.parse_type("String")], instance_type: RBS::Parser.parse_type("Object"))

v = type("untyped")
p [:Any, :to_s, view(v.to_s)]

v = type("bool")
other = type("bool")
p [:Base, :==, view([v == other, v == nil])]
p [:Base, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:Base, :has_classish_type?, view(v.has_classish_type?)]
p [:Base, :has_self_type?, view(v.has_self_type?)]
p [:Base, :hash, view(v.hash == other.hash)]
p [:Base, :location, view(v.location)]
p [:Base, :to_json, view(JSON.parse(v.to_json).keys.sort)]
p [:Base, :to_s, view(v.to_s)]
p [:Base, :with_nonreturn_void?, view(v.with_nonreturn_void?)]

v = type("instance")
p [:Instance, :sub, view(v.sub(substitution))]

v = type("void")
items = []
v.each_type { |item| items << view(item) }
p [:EmptyEachType, :each_type, view(items)]
p [:EmptyEachType, :map_type, view(v.map_type { |x| x.sub(substitution) })]

v = type("nil")
p [:NoFreeVariables, :free_variables, view(v.free_variables)]

v = type("self")
p [:NoSubst, :sub, view(v.sub(substitution))]

v = type("bool")
p [:NoTypeName, :map_type_name, view(v.map_type_name { |x| x.absolute! })]

v = type("A")
other = type("A")
p [:Variable, :==, view([v == other, v == nil])]
p [:Variable, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:Variable, :free_variables, view(v.free_variables)]
p [:Variable, :has_classish_type?, view(v.has_classish_type?)]
p [:Variable, :has_self_type?, view(v.has_self_type?)]
p [:Variable, :hash, view(v.hash == other.hash)]
p [:Variable, :location, view(v.location)]
p [:Variable, :name, view(v.name)]
p [:Variable, :sub, view(v.sub(substitution))]
p [:Variable, :to_json, view(JSON.parse(v.to_json).keys.sort)]
p [:Variable, :to_s, view(v.to_s)]
p [:Variable, :with_nonreturn_void?, view(v.with_nonreturn_void?)]

v = type(":tag")
other = type(":tag")
p [:Literal, :==, view([v == other, v == nil])]
p [:Literal, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:Literal, :has_classish_type?, view(v.has_classish_type?)]
p [:Literal, :has_self_type?, view(v.has_self_type?)]
p [:Literal, :hash, view(v.hash == other.hash)]
p [:Literal, :literal, view(v.literal)]
p [:Literal, :location, view(v.location)]
p [:Literal, :to_json, view(JSON.parse(v.to_json).keys.sort)]
p [:Literal, :to_s, view(v.to_s)]
p [:Literal, :with_nonreturn_void?, view(v.with_nonreturn_void?)]
