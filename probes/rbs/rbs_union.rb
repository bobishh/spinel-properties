# targets: RBS::Types::Union#== RBS::Types::Union#each_type RBS::Types::Union#eql? RBS::Types::Union#free_variables RBS::Types::Union#has_classish_type? RBS::Types::Union#has_self_type? RBS::Types::Union#hash RBS::Types::Union#location RBS::Types::Union#map_type RBS::Types::Union#map_type_name RBS::Types::Union#sub RBS::Types::Union#to_json RBS::Types::Union#to_s RBS::Types::Union#types RBS::Types::Union#with_nonreturn_void? RBS::Types::Intersection#== RBS::Types::Intersection#each_type RBS::Types::Intersection#eql? RBS::Types::Intersection#free_variables RBS::Types::Intersection#has_classish_type? RBS::Types::Intersection#has_self_type? RBS::Types::Intersection#hash RBS::Types::Intersection#location RBS::Types::Intersection#map_type RBS::Types::Intersection#map_type_name RBS::Types::Intersection#sub RBS::Types::Intersection#to_json RBS::Types::Intersection#to_s RBS::Types::Intersection#types RBS::Types::Intersection#with_nonreturn_void? RBS::Types::Optional#== RBS::Types::Optional#each_type RBS::Types::Optional#eql? RBS::Types::Optional#free_variables RBS::Types::Optional#has_classish_type? RBS::Types::Optional#has_self_type? RBS::Types::Optional#hash RBS::Types::Optional#location RBS::Types::Optional#map_type RBS::Types::Optional#map_type_name RBS::Types::Optional#sub RBS::Types::Optional#to_json RBS::Types::Optional#to_s RBS::Types::Optional#type RBS::Types::Optional#with_nonreturn_void? RBS::Types::Tuple#== RBS::Types::Tuple#each_type RBS::Types::Tuple#eql? RBS::Types::Tuple#free_variables RBS::Types::Tuple#has_classish_type? RBS::Types::Tuple#has_self_type? RBS::Types::Tuple#hash RBS::Types::Tuple#location RBS::Types::Tuple#map_type RBS::Types::Tuple#map_type_name RBS::Types::Tuple#sub RBS::Types::Tuple#to_json RBS::Types::Tuple#to_s RBS::Types::Tuple#types RBS::Types::Tuple#with_nonreturn_void? RBS::Types::Record#== RBS::Types::Record#all_fields RBS::Types::Record#each_type RBS::Types::Record#eql? RBS::Types::Record#fields RBS::Types::Record#free_variables RBS::Types::Record#has_classish_type? RBS::Types::Record#has_self_type? RBS::Types::Record#hash RBS::Types::Record#location RBS::Types::Record#map_type RBS::Types::Record#map_type_name RBS::Types::Record#optional_fields RBS::Types::Record#sub RBS::Types::Record#to_json RBS::Types::Record#to_s RBS::Types::Record#with_nonreturn_void? RBS::Types::Proc#== RBS::Types::Proc#block RBS::Types::Proc#each_type RBS::Types::Proc#eql? RBS::Types::Proc#free_variables RBS::Types::Proc#has_classish_type? RBS::Types::Proc#has_self_type? RBS::Types::Proc#hash RBS::Types::Proc#location RBS::Types::Proc#map_type RBS::Types::Proc#map_type_name RBS::Types::Proc#self_type RBS::Types::Proc#sub RBS::Types::Proc#to_json RBS::Types::Proc#to_s RBS::Types::Proc#type RBS::Types::Proc#with_nonreturn_void?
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

v = type("A | Integer | self")
other = type("A | Integer | self")
p [:Union, :==, view([v == other, v == nil])]
items = []
v.each_type { |item| items << view(item) }
p [:Union, :each_type, view(items)]
p [:Union, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:Union, :free_variables, view(v.free_variables)]
p [:Union, :has_classish_type?, view(v.has_classish_type?)]
p [:Union, :has_self_type?, view(v.has_self_type?)]
p [:Union, :hash, view(v.hash == other.hash)]
p [:Union, :location, view(v.location)]
p [:Union, :map_type, view(v.map_type { |x| x.sub(substitution) })]
p [:Union, :map_type_name, view(v.map_type_name { |x| x.absolute! })]
p [:Union, :sub, view(v.sub(substitution))]
p [:Union, :to_json, view(JSON.parse(v.to_json).keys.sort)]
p [:Union, :to_s, view(v.to_s)]
p [:Union, :types, view(v.types)]
p [:Union, :with_nonreturn_void?, view(v.with_nonreturn_void?)]

v = type("A & _Read")
other = type("A & _Read")
p [:Intersection, :==, view([v == other, v == nil])]
items = []
v.each_type { |item| items << view(item) }
p [:Intersection, :each_type, view(items)]
p [:Intersection, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:Intersection, :free_variables, view(v.free_variables)]
p [:Intersection, :has_classish_type?, view(v.has_classish_type?)]
p [:Intersection, :has_self_type?, view(v.has_self_type?)]
p [:Intersection, :hash, view(v.hash == other.hash)]
p [:Intersection, :location, view(v.location)]
p [:Intersection, :map_type, view(v.map_type { |x| x.sub(substitution) })]
p [:Intersection, :map_type_name, view(v.map_type_name { |x| x.absolute! })]
p [:Intersection, :sub, view(v.sub(substitution))]
p [:Intersection, :to_json, view(JSON.parse(v.to_json).keys.sort)]
p [:Intersection, :to_s, view(v.to_s)]
p [:Intersection, :types, view(v.types)]
p [:Intersection, :with_nonreturn_void?, view(v.with_nonreturn_void?)]

v = type("A?")
other = type("A?")
p [:Optional, :==, view([v == other, v == nil])]
items = []
v.each_type { |item| items << view(item) }
p [:Optional, :each_type, view(items)]
p [:Optional, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:Optional, :free_variables, view(v.free_variables)]
p [:Optional, :has_classish_type?, view(v.has_classish_type?)]
p [:Optional, :has_self_type?, view(v.has_self_type?)]
p [:Optional, :hash, view(v.hash == other.hash)]
p [:Optional, :location, view(v.location)]
p [:Optional, :map_type, view(v.map_type { |x| x.sub(substitution) })]
p [:Optional, :map_type_name, view(v.map_type_name { |x| x.absolute! })]
p [:Optional, :sub, view(v.sub(substitution))]
p [:Optional, :to_json, view(JSON.parse(v.to_json).keys.sort)]
p [:Optional, :to_s, view(v.to_s)]
p [:Optional, :type, view(v.type)]
p [:Optional, :with_nonreturn_void?, view(v.with_nonreturn_void?)]

v = type("[A, self, String]")
other = type("[A, self, String]")
p [:Tuple, :==, view([v == other, v == nil])]
items = []
v.each_type { |item| items << view(item) }
p [:Tuple, :each_type, view(items)]
p [:Tuple, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:Tuple, :free_variables, view(v.free_variables)]
p [:Tuple, :has_classish_type?, view(v.has_classish_type?)]
p [:Tuple, :has_self_type?, view(v.has_self_type?)]
p [:Tuple, :hash, view(v.hash == other.hash)]
p [:Tuple, :location, view(v.location)]
p [:Tuple, :map_type, view(v.map_type { |x| x.sub(substitution) })]
p [:Tuple, :map_type_name, view(v.map_type_name { |x| x.absolute! })]
p [:Tuple, :sub, view(v.sub(substitution))]
p [:Tuple, :to_json, view(JSON.parse(v.to_json).keys.sort)]
p [:Tuple, :to_s, view(v.to_s)]
p [:Tuple, :types, view(v.types)]
p [:Tuple, :with_nonreturn_void?, view(v.with_nonreturn_void?)]

v = type("{ name: String, ?age: A }")
other = type("{ name: String, ?age: A }")
p [:Record, :==, view([v == other, v == nil])]
p [:Record, :all_fields, view(v.all_fields)]
items = []
v.each_type { |item| items << view(item) }
p [:Record, :each_type, view(items)]
p [:Record, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:Record, :fields, view(v.fields)]
p [:Record, :free_variables, view(v.free_variables)]
p [:Record, :has_classish_type?, view(v.has_classish_type?)]
p [:Record, :has_self_type?, view(v.has_self_type?)]
p [:Record, :hash, view(v.hash == other.hash)]
p [:Record, :location, view(v.location)]
p [:Record, :map_type, view(v.map_type { |x| x.sub(substitution) })]
p [:Record, :map_type_name, view(v.map_type_name { |x| x.absolute! })]
p [:Record, :optional_fields, view(v.optional_fields)]
p [:Record, :sub, view(v.sub(substitution))]
p [:Record, :to_json, view(JSON.parse(v.to_json).keys.sort)]
p [:Record, :to_s, view(v.to_s)]
p [:Record, :with_nonreturn_void?, view(v.with_nonreturn_void?)]

v = type("^(A) -> Integer")
other = type("^(A) -> Integer")
p [:Proc, :==, view([v == other, v == nil])]
p [:Proc, :block, view(v.block)]
items = []
v.each_type { |item| items << view(item) }
p [:Proc, :each_type, view(items)]
p [:Proc, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:Proc, :free_variables, view(v.free_variables)]
p [:Proc, :has_classish_type?, view(v.has_classish_type?)]
p [:Proc, :has_self_type?, view(v.has_self_type?)]
p [:Proc, :hash, view(v.hash == other.hash)]
p [:Proc, :location, view(v.location)]
p [:Proc, :map_type, view(v.map_type { |x| x.sub(substitution) })]
p [:Proc, :map_type_name, view(v.map_type_name { |x| x.absolute! })]
p [:Proc, :self_type, view(v.self_type)]
p [:Proc, :sub, view(v.sub(substitution))]
p [:Proc, :to_json, view(JSON.parse(v.to_json).keys.sort)]
p [:Proc, :to_s, view(v.to_s)]
p [:Proc, :type, view(v.type)]
p [:Proc, :with_nonreturn_void?, view(v.with_nonreturn_void?)]
