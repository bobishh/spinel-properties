# targets: RBS::TypeAliasDependency#build_dependencies RBS::TypeAliasDependency#circular_definition? RBS::TypeAliasDependency#dependencies RBS::TypeAliasDependency#dependencies_of RBS::TypeAliasDependency#direct_dependencies RBS::TypeAliasDependency#direct_dependencies_of RBS::TypeAliasDependency#env RBS::TypeAliasDependency#transitive_closure RBS::TypeAliasRegularity#build_alias_type RBS::TypeAliasRegularity#builder RBS::TypeAliasRegularity#compatible_args? RBS::TypeAliasRegularity#diagnostics RBS::TypeAliasRegularity#each_alias_type RBS::TypeAliasRegularity#each_mutual_alias_defs RBS::TypeAliasRegularity#env RBS::TypeAliasRegularity#nonregular? RBS::TypeAliasRegularity#validate RBS::TypeAliasRegularity#validate_alias_type RBS::TypeAliasRegularity.validate RBS::TypeAliasRegularity::Diagnostic#nonregular_type RBS::TypeAliasRegularity::Diagnostic#type_name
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
name = id("maybe")
graph = RBS::TypeAliasDependency.new(env: env)
graph.build_dependencies
graph.transitive_closure
p [:closure, graph.env.equal?(env), graph.dependencies.size, graph.direct_dependencies.size, graph.direct_dependencies_of(name).size, graph.dependencies_of(name).size, graph.circular_definition?(name)]
checker = RBS::TypeAliasRegularity.new(env: env)
checker.validate
type = checker.build_alias_type(name)
checker.validate_alias_type(type, [name], {})
p [:regular, checker.env.equal?(env), checker.builder.class, type.to_s, checker.compatible_args?(type.args, type.args), checker.nonregular?(name), checker.diagnostics.size]
p [:global, RBS::TypeAliasRegularity.validate(env: env).diagnostics.size]
names = []
checker.each_mutual_alias_defs { |group| names << group.map(&:to_s) }
checker.each_alias_type(type) { |member| names << member.to_s }
p [:groups, names]
record = RBS::TypeAliasRegularity::Diagnostic.new(type_name: name, nonregular_type: type)
p [:diagnostic, record.type_name.to_s, record.nonregular_type.to_s]
