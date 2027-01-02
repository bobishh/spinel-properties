# targets: RBS::DefinitionBuilder#define_interface RBS::DefinitionBuilder#define_instance RBS::DefinitionBuilder#import_methods RBS::DefinitionBuilder#define_method RBS::DefinitionBuilder#source_location RBS::DefinitionBuilder#insert_variable RBS::DefinitionBuilder#validate_params_with RBS::MethodNameHelper#method_name_string
require "rbs"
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
def blank(source)
  RBS::Definition.new(type_name: source.type_name,entry: source.entry,self_type: source.self_type,ancestors: source.ancestors)
end
sub = RBS::Substitution.new
interface = blank(builder.build_interface(iface))
builder.define_interface(interface,iface,sub)
p [:interface,interface.methods.keys]
definition = blank(builder.build_instance(marker))
builder.define_instance(definition,marker,sub,define_class_vars: true)
p [:defined,definition.methods.keys]
methods = builder.method_builder.build_instance(marker)
copy = blank(definition)
builder.import_methods(copy,marker,methods,{},sub,nil)
p [:imported,copy.methods.keys]
target = {}
builder.define_method(target,blank(definition),methods.methods.fetch(:tag),sub,nil,defined_in: marker)
p [:single,target.keys]
decl = decls.find { |d| d.respond_to?(:name) && d.name.to_s=="Box" }
p [:location,builder.source_location(:super,decl)&.source,builder.source_location(nil,decl).start_line]
vars = {}
builder.insert_variable(box,vars,name: :@x,type: RBS::Parser.parse_type("Integer"),source: decl)
p [:variable,vars.fetch(:@x).type.to_s]
result = RBS::VarianceCalculator::Result.new(variables: [:A])
invalid = []
builder.validate_params_with(decl.type_params,result: result) { |param| invalid << param.name }
p [:variance,invalid]
Name = Data.define(:type_name,:method_name,:kind) { include RBS::MethodNameHelper }
[:instance,:singleton].each { |kind| p [:display,Name.new(box,:get,kind).method_name_string] }
