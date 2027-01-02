# targets: RBS::MethodType#== RBS::MethodType#block RBS::MethodType#each_type RBS::MethodType#free_variables RBS::MethodType#has_classish_type? RBS::MethodType#has_self_type? RBS::MethodType#location RBS::MethodType#map_type RBS::MethodType#map_type_bound RBS::MethodType#sub RBS::MethodType#to_json RBS::MethodType#to_s RBS::MethodType#type RBS::MethodType#type_param_names RBS::MethodType#type_params RBS::MethodType#update RBS::MethodType#with_nonreturn_void? RBS::Types::Block#== RBS::Types::Block#location RBS::Types::Block#map_type RBS::Types::Block#required RBS::Types::Block#self_type RBS::Types::Block#sub RBS::Types::Block#to_json RBS::Types::Block#type RBS::Types::Function#== RBS::Types::Function#amap RBS::Types::Function#drop_head RBS::Types::Function#drop_tail RBS::Types::Function#each_param RBS::Types::Function#each_type RBS::Types::Function#empty? RBS::Types::Function#eql? RBS::Types::Function#free_variables RBS::Types::Function#has_classish_type? RBS::Types::Function#has_keyword? RBS::Types::Function#has_self_type? RBS::Types::Function#hash RBS::Types::Function#hmapv RBS::Types::Function#map_type RBS::Types::Function#map_type_name RBS::Types::Function#optional_keywords RBS::Types::Function#optional_positionals RBS::Types::Function#param_to_s RBS::Types::Function#required_keywords RBS::Types::Function#required_positionals RBS::Types::Function#rest_keywords RBS::Types::Function#rest_positionals RBS::Types::Function#return_to_s RBS::Types::Function#return_type RBS::Types::Function#sub RBS::Types::Function#to_json RBS::Types::Function#trailing_positionals RBS::Types::Function#update RBS::Types::Function#with_nonreturn_void? RBS::Types::Function#with_return_type RBS::Types::Function::Param#== RBS::Types::Function::Param#eql? RBS::Types::Function::Param#hash RBS::Types::Function::Param#location RBS::Types::Function::Param#map_type RBS::Types::Function::Param#name RBS::Types::Function::Param#to_json RBS::Types::Function::Param#to_s RBS::Types::Function::Param#type RBS::Types::UntypedFunction#== RBS::Types::UntypedFunction#each_param RBS::Types::UntypedFunction#each_type RBS::Types::UntypedFunction#empty? RBS::Types::UntypedFunction#eql? RBS::Types::UntypedFunction#free_variables RBS::Types::UntypedFunction#has_classish_type? RBS::Types::UntypedFunction#has_self_type? RBS::Types::UntypedFunction#hash RBS::Types::UntypedFunction#map_type RBS::Types::UntypedFunction#map_type_name RBS::Types::UntypedFunction#param_to_s RBS::Types::UntypedFunction#return_to_s RBS::Types::UntypedFunction#return_type RBS::Types::UntypedFunction#sub RBS::Types::UntypedFunction#to_json RBS::Types::UntypedFunction#update RBS::Types::UntypedFunction#with_nonreturn_void? RBS::Types::UntypedFunction#with_return_type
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

def method_sig
  RBS::Parser.parse_method_type("(A a, ?Integer o, *String xs, A tail, key: String, ?other: bool, **Integer kw) { (String) -> bool } -> A", variables: [:A])
end

substitution = RBS::Substitution.build([:A], [RBS::Parser.parse_type("String")], instance_type: RBS::Parser.parse_type("Object"))

v = method_sig
other = method_sig
p [:MethodType, :==, view([v == other, v == nil])]
p [:MethodType, :block, view(v.block)]
items = []
v.each_type { |item| items << view(item) }
p [:MethodType, :each_type, view(items)]
p [:MethodType, :free_variables, view(v.free_variables)]
p [:MethodType, :has_classish_type?, view(v.has_classish_type?)]
p [:MethodType, :has_self_type?, view(v.has_self_type?)]
p [:MethodType, :location, view(v.location)]
p [:MethodType, :map_type, view(v.map_type { |x| x.sub(substitution) })]
p [:MethodType, :map_type_bound, view(v.map_type_bound { |x| x.sub(substitution) })]
p [:MethodType, :sub, view(v.sub(substitution))]
p [:MethodType, :to_json, view(JSON.parse(v.to_json).keys.sort)]
p [:MethodType, :to_s, view(v.to_s)]
p [:MethodType, :type, view(v.type)]
p [:MethodType, :type_param_names, view(v.type_param_names)]
p [:MethodType, :type_params, view(v.type_params)]
p [:MethodType, :update, view(v.update == v)]
p [:MethodType, :with_nonreturn_void?, view(v.with_nonreturn_void?)]

v = method_sig.block
other = method_sig.block
p [:Block, :==, view([v == other, v == nil])]
p [:Block, :location, view(v.location)]
p [:Block, :map_type, view(v.map_type { |x| x.sub(substitution) })]
p [:Block, :required, view(v.required)]
p [:Block, :self_type, view(v.self_type)]
p [:Block, :sub, view(v.sub(substitution))]
p [:Block, :to_json, view(JSON.parse(v.to_json).keys.sort)]
p [:Block, :type, view(v.type)]

v = method_sig.type
other = method_sig.type
p [:Function, :==, view([v == other, v == nil])]
p [:Function, :amap, view(v.amap(v.required_positionals) { |item| item.name })]
p [:Function, :drop_head, view(v.drop_head)]
p [:Function, :drop_tail, view(v.drop_tail)]
items = []
v.each_param { |item| items << view(item) }
p [:Function, :each_param, view(items)]
items = []
v.each_type { |item| items << view(item) }
p [:Function, :each_type, view(items)]
p [:Function, :empty?, view(v.empty?)]
p [:Function, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:Function, :free_variables, view(v.free_variables)]
p [:Function, :has_classish_type?, view(v.has_classish_type?)]
p [:Function, :has_keyword?, view(v.has_keyword?)]
p [:Function, :has_self_type?, view(v.has_self_type?)]
p [:Function, :hash, view(v.hash == other.hash)]
p [:Function, :hmapv, view(v.hmapv(v.required_keywords) { |item| item.type })]
p [:Function, :map_type, view(v.map_type { |x| x.sub(substitution) })]
p [:Function, :map_type_name, view(v.map_type_name { |x| x.absolute! })]
p [:Function, :optional_keywords, view(v.optional_keywords)]
p [:Function, :optional_positionals, view(v.optional_positionals)]
p [:Function, :param_to_s, view(v.param_to_s)]
p [:Function, :required_keywords, view(v.required_keywords)]
p [:Function, :required_positionals, view(v.required_positionals)]
p [:Function, :rest_keywords, view(v.rest_keywords)]
p [:Function, :rest_positionals, view(v.rest_positionals)]
p [:Function, :return_to_s, view(v.return_to_s)]
p [:Function, :return_type, view(v.return_type)]
p [:Function, :sub, view(v.sub(substitution))]
p [:Function, :to_json, view(JSON.parse(v.to_json).keys.sort)]
p [:Function, :trailing_positionals, view(v.trailing_positionals)]
p [:Function, :update, view(v.update == v)]
p [:Function, :with_nonreturn_void?, view(v.with_nonreturn_void?)]
p [:Function, :with_return_type, view(v.with_return_type(RBS::Parser.parse_type('nil')))]

v = method_sig.type.required_positionals.first
other = method_sig.type.required_positionals.first
p [:Param, :==, view([v == other, v == nil])]
p [:Param, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:Param, :hash, view(v.hash == other.hash)]
p [:Param, :location, view(v.location)]
p [:Param, :map_type, view(v.map_type { |x| x.sub(substitution) })]
p [:Param, :name, view(v.name)]
p [:Param, :to_json, view(JSON.parse(v.to_json).keys.sort)]
p [:Param, :to_s, view(v.to_s)]
p [:Param, :type, view(v.type)]

v = RBS::Parser.parse_method_type("(?) -> void").type
other = RBS::Parser.parse_method_type("(?) -> void").type
p [:UntypedFunction, :==, view([v == other, v == nil])]
items = []
v.each_param { |item| items << view(item) }
p [:UntypedFunction, :each_param, view(items)]
items = []
v.each_type { |item| items << view(item) }
p [:UntypedFunction, :each_type, view(items)]
p [:UntypedFunction, :empty?, view(v.empty?)]
p [:UntypedFunction, :eql?, view([v.eql?(other), v.eql?(nil)])]
p [:UntypedFunction, :free_variables, view(v.free_variables)]
p [:UntypedFunction, :has_classish_type?, view(v.has_classish_type?)]
p [:UntypedFunction, :has_self_type?, view(v.has_self_type?)]
p [:UntypedFunction, :hash, view(v.hash == other.hash)]
p [:UntypedFunction, :map_type, view(v.map_type { |x| x.sub(substitution) })]
p [:UntypedFunction, :map_type_name, view(v.map_type_name { |x| x.absolute! })]
p [:UntypedFunction, :param_to_s, view(v.param_to_s)]
p [:UntypedFunction, :return_to_s, view(v.return_to_s)]
p [:UntypedFunction, :return_type, view(v.return_type)]
p [:UntypedFunction, :sub, view(v.sub(substitution))]
p [:UntypedFunction, :to_json, view(JSON.parse(v.to_json).keys.sort)]
p [:UntypedFunction, :update, view(v.update == v)]
p [:UntypedFunction, :with_nonreturn_void?, view(v.with_nonreturn_void?)]
p [:UntypedFunction, :with_return_type, view(v.with_return_type(RBS::Parser.parse_type('nil')))]
