# targets: RBS::Types::Application#== RBS::Types::Application#args RBS::Types::Application#each_type RBS::Types::Application#eql? RBS::Types::Application#free_variables RBS::Types::Application#has_classish_type? RBS::Types::Application#has_self_type? RBS::Types::Application#hash RBS::Types::Application#name RBS::Types::Application#to_s RBS::Types::Application#with_nonreturn_void? RBS::Types::ClassInstance#location RBS::Types::ClassInstance#map_type RBS::Types::ClassInstance#map_type_name RBS::Types::ClassInstance#sub RBS::Types::ClassInstance#to_json RBS::Types::ClassSingleton#== RBS::Types::ClassSingleton#eql? RBS::Types::ClassSingleton#has_classish_type? RBS::Types::ClassSingleton#has_self_type? RBS::Types::ClassSingleton#hash RBS::Types::ClassSingleton#location RBS::Types::ClassSingleton#map_type_name RBS::Types::ClassSingleton#name RBS::Types::ClassSingleton#to_json RBS::Types::ClassSingleton#to_s RBS::Types::ClassSingleton#with_nonreturn_void? RBS::Types::Alias#location RBS::Types::Alias#map_type RBS::Types::Alias#map_type_name RBS::Types::Alias#sub RBS::Types::Alias#to_json RBS::Types::Interface#location RBS::Types::Interface#map_type RBS::Types::Interface#map_type_name RBS::Types::Interface#sub RBS::Types::Interface#to_json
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

v = type("Box[A]")
other = type("Box[A]")
p [:Application, :==, view([v == other, v == nil])]
p [:Application, :args, view(v.args)]
items = []
v.each_type { |item| items << view(item) }
p [:Application, :each_type, view(items)]
p [:Application, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:Application, :free_variables, view(v.free_variables)]
p [:Application, :has_classish_type?, view(v.has_classish_type?)]
p [:Application, :has_self_type?, view(v.has_self_type?)]
p [:Application, :hash, view(v.hash == other.hash)]
p [:Application, :name, view(v.name)]
p [:Application, :to_s, view(v.to_s)]
p [:Application, :with_nonreturn_void?, view(v.with_nonreturn_void?)]

v = type("Box[A]")
p [:ClassInstance, :location, view(v.location)]
p [:ClassInstance, :map_type, view(v.map_type { |x| x.sub(substitution) })]
p [:ClassInstance, :map_type_name, view(v.map_type_name { |x| x.absolute! })]
p [:ClassInstance, :sub, view(v.sub(substitution))]
p [:ClassInstance, :to_json, view(JSON.parse(v.to_json).keys.sort)]

v = type("singleton(Box)")
other = type("singleton(Box)")
p [:ClassSingleton, :==, view([v == other, v == nil])]
p [:ClassSingleton, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:ClassSingleton, :has_classish_type?, view(v.has_classish_type?)]
p [:ClassSingleton, :has_self_type?, view(v.has_self_type?)]
p [:ClassSingleton, :hash, view(v.hash == other.hash)]
p [:ClassSingleton, :location, view(v.location)]
p [:ClassSingleton, :map_type_name, view(v.map_type_name { |x| x.absolute! })]
p [:ClassSingleton, :name, view(v.name)]
p [:ClassSingleton, :to_json, view(JSON.parse(v.to_json).keys.sort)]
p [:ClassSingleton, :to_s, view(v.to_s)]
p [:ClassSingleton, :with_nonreturn_void?, view(v.with_nonreturn_void?)]

v = type("item[A]")
p [:Alias, :location, view(v.location)]
p [:Alias, :map_type, view(v.map_type { |x| x.sub(substitution) })]
p [:Alias, :map_type_name, view(v.map_type_name { |x| x.absolute! })]
p [:Alias, :sub, view(v.sub(substitution))]
p [:Alias, :to_json, view(JSON.parse(v.to_json).keys.sort)]

v = type("_Read[A]")
p [:Interface, :location, view(v.location)]
p [:Interface, :map_type, view(v.map_type { |x| x.sub(substitution) })]
p [:Interface, :map_type_name, view(v.map_type_name { |x| x.absolute! })]
p [:Interface, :sub, view(v.sub(substitution))]
p [:Interface, :to_json, view(JSON.parse(v.to_json).keys.sort)]
