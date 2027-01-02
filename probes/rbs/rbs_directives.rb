# targets: RBS::AST::Directives::ResolveTypeNames#location RBS::AST::Directives::ResolveTypeNames#value RBS::AST::Directives::Use#clauses RBS::AST::Directives::Use#location RBS::AST::Directives::Use::SingleClause#location RBS::AST::Directives::Use::SingleClause#new_name RBS::AST::Directives::Use::SingleClause#type_name RBS::AST::Directives::Use::WildcardClause#location RBS::AST::Directives::Use::WildcardClause#namespace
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

v = dirs[0]
p [:ResolveTypeNames, :location, view(v.location)]
p [:ResolveTypeNames, :value, view(v.value)]

v = dirs[1]
p [:Use, :clauses, view(v.clauses)]
p [:Use, :location, view(v.location)]

v = dirs[1].clauses[0]
p [:SingleClause, :location, view(v.location)]
p [:SingleClause, :new_name, view(v.new_name)]
p [:SingleClause, :type_name, view(v.type_name)]

v = dirs[1].clauses[1]
p [:WildcardClause, :location, view(v.location)]
p [:WildcardClause, :namespace, view(v.namespace)]
