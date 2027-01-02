# targets: RBS::EnvironmentLoader::Library#name RBS::EnvironmentLoader::Library#version RBS::EnvironmentLoader::Library#name= RBS::EnvironmentLoader::Library#version= RBS::Prototype::RB::Context#singleton RBS::Prototype::RB::Context#module_function RBS::Prototype::RB::Context#in_def RBS::Prototype::RB::Context#namespace RBS::Prototype::RB::Context#singleton= RBS::Prototype::RB::Context#in_def= RBS::Prototype::RB::Context#namespace= RBS::Prototype::RB::Context#module_function= RBS::DefinitionBuilder::MethodBuilder::Methods::Definition#name RBS::DefinitionBuilder::MethodBuilder::Methods::Definition#type RBS::DefinitionBuilder::MethodBuilder::Methods::Definition#originals RBS::DefinitionBuilder::MethodBuilder::Methods::Definition#overloads RBS::DefinitionBuilder::MethodBuilder::Methods::Definition#accessibilities RBS::DefinitionBuilder::MethodBuilder::Methods::Definition#name= RBS::DefinitionBuilder::MethodBuilder::Methods::Definition#type= RBS::DefinitionBuilder::MethodBuilder::Methods::Definition#originals= RBS::DefinitionBuilder::MethodBuilder::Methods::Definition#overloads= RBS::DefinitionBuilder::MethodBuilder::Methods::Definition#accessibilities=
require "rubygems"
require "rbs"
require "rbs/prototype/rb"
entry = RBS::EnvironmentLoader::Library.new(name: "stdlib")
p [entry.name, entry.version]
entry.name = "math"
entry.version = "1.1"
p [entry.name, entry.version]
context = RBS::Prototype::RB::Context.initial
p [context.singleton, context.module_function, context.in_def, context.namespace.to_s]
context.singleton = true
context.in_def = true
context.namespace = RBS::Namespace.parse("::Demo::")
context.module_function = false
p [context.singleton, context.module_function, context.in_def, context.namespace.to_s]
definition = RBS::DefinitionBuilder::MethodBuilder::Methods::Definition.empty(name: :color, type: :instance)
p [definition.name, definition.type, definition.originals, definition.overloads, definition.accessibilities]
definition.name = :render
definition.type = :singleton
definition.originals = []
definition.overloads = []
definition.accessibilities = [:public]
p [definition.name, definition.type, definition.originals, definition.overloads, definition.accessibilities]
