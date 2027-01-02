# targets: RBS::VarianceCalculator#builder RBS::VarianceCalculator#env RBS::VarianceCalculator#function RBS::VarianceCalculator#in_inherit RBS::VarianceCalculator#in_method_type RBS::VarianceCalculator#in_type_alias RBS::VarianceCalculator#negate RBS::VarianceCalculator#type RBS::VarianceCalculator::Result#compatible? RBS::VarianceCalculator::Result#contravariant RBS::VarianceCalculator::Result#covariant RBS::VarianceCalculator::Result#each RBS::VarianceCalculator::Result#include? RBS::VarianceCalculator::Result#incompatible? RBS::VarianceCalculator::Result#invariant RBS::VarianceCalculator::Result#result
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
calc = RBS::VarianceCalculator.new(builder: builder)
sig = RBS::Parser.parse_method_type("(A) -> B", variables: [:A, :B])
result = calc.in_method_type(method_type: sig, variables: [:A, :B])
p [:inferred, result.result, result.include?(:A), result.include?(:X), calc.builder.equal?(builder), calc.env.equal?(env)]
p [:compatible, result.compatible?(:A, with_annotation: :contravariant), result.incompatible?(RBS::Parser.parse_type_params("[out A, out B]"))&.to_a]
v = RBS::Types::Variable.build(:A)
p [:inherit, calc.in_inherit(name: box, args: [v], variables: [:A]).result, calc.in_type_alias(name: id("maybe")).result]
calc.type(v, result: result, context: :covariant)
calc.function(sig.type, result: result, context: :contravariant)
p [:mixed, result.result, calc.negate(:covariant)]
r = RBS::VarianceCalculator::Result.new(variables: [:X, :Y])
r.covariant(:X)
r.contravariant(:Y)
r.invariant(:X)
r.each { |k,v| p [:variance, k, v] }
