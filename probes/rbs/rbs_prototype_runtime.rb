# targets: RBS::Prototype::Runtime#parse RBS::Prototype::Runtime#patterns RBS::Prototype::Runtime#merge RBS::Prototype::Runtime#todo RBS::Prototype::Runtime#todo_object RBS::Prototype::Runtime#owners_included RBS::Prototype::Runtime#env RBS::Prototype::Runtime#builder RBS::Prototype::Runtime#outline= RBS::Prototype::Runtime#outline RBS::Prototype::Runtime#target? RBS::Prototype::Runtime#target_method? RBS::Prototype::Runtime#decls RBS::Prototype::Runtime#method_type RBS::Prototype::Runtime#block_from_ast_of RBS::Prototype::Runtime#type_args RBS::Prototype::Runtime#type_params RBS::Prototype::Runtime#generate_super_class RBS::Prototype::Runtime#ensure_outer_module_declarations RBS::Prototype::Runtime#generate_methods RBS::Prototype::Runtime#merge_rbs RBS::Prototype::Runtime#generate_constants RBS::Prototype::Runtime#generate_module RBS::Prototype::Runtime#generate_class RBS::Prototype::Runtime#generate_mixin RBS::Prototype::Runtime::Reflection.object_class RBS::Prototype::Runtime::Reflection.constants_of RBS::Prototype::Runtime::StructGenerator.generatable? RBS::Prototype::Runtime::ValueObjectBase#build_decl RBS::Prototype::Runtime::DataGenerator.generatable?
require "rbs"
module ExampleRuntime
  VERSION = 1
  module Tag
    def tag = :tag
  end
  class Box
    include Tag
    VALUE = 10
    def read(n, flag: true)
      yield n if flag
    end
  end
  Pair = Struct.new(:a,:b)
  Entry = Data.define(:key,:value)
end
rt = RBS::Prototype::Runtime
env = RBS::Environment.new
runtime = rt.new(patterns: ["ExampleRuntime*"],env: env,merge: false)
runtime.parse("rbs")
p [:options,runtime.patterns,runtime.merge,runtime.todo,runtime.todo_object,runtime.owners_included,runtime.env.equal?(env),runtime.builder.class]
runtime.outline = false
mod = ExampleRuntime::Box
p [:target,runtime.outline,runtime.target?(mod),runtime.target?(String),runtime.target_method?(mod,instance: :read),runtime.target_method?(mod,instance: :tag)]
p [:classes,runtime.decls.map{|decl| decl.name.to_s}.sort]
method = mod.instance_method(:read)
p [:method,runtime.method_type(method).to_s,runtime.block_from_ast_of(method)&.class]
name = RBS::TypeName.parse("ExampleRuntime::Box")
p [:args,runtime.type_args(name).size,runtime.type_params(mod).size,runtime.generate_super_class(mod)&.class]
p [:outer,runtime.ensure_outer_module_declarations(mod).map(&:class).map(&:to_s).sort]
members = []
runtime.generate_methods(mod,name,members)
p [:methods,members.map{|m| m.name.to_s}.sort,runtime.merge_rbs(name,members,instance: :read) { :fallback }]
constants = []
runtime.generate_constants(mod,constants)
p [:constants,constants.map{|d| d.name.to_s}.sort]
runtime.generate_module(ExampleRuntime)
runtime.generate_class(mod)
decl = runtime.ensure_outer_module_declarations(mod).find { |entry| entry.respond_to?(:name) && entry.name.to_s=="Box" }
runtime.generate_mixin(mod,decl,name,name.absolute!)
p [:mixins,decl.members.grep(RBS::AST::Members::Include).map{|m| m.name.to_s}]
p [:reflect,rt::Reflection.object_class(mod),rt::Reflection.constants_of(mod,false).sort]
[[rt::StructGenerator,ExampleRuntime::Pair],[rt::DataGenerator,ExampleRuntime::Entry]].each do |gen,klass|
  p [:generator,gen,gen.generatable?(klass),gen.generatable?(String),gen.new(klass).build_decl.members.size]
end
