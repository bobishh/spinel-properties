# targets: Psych::Visitors::YAMLTree#visit_Array Psych::Visitors::YAMLTree#visit_Hash Psych::Visitors::YAMLTree#visit_Float Psych::Visitors::YAMLTree#visit_Integer Psych::Visitors::YAMLTree#visit_TrueClass Psych::Visitors::YAMLTree#visit_FalseClass Psych::Visitors::YAMLTree#visit_NilClass Psych::Visitors::YAMLTree#visit_String Psych::Visitors::YAMLTree#visit_Symbol
require "psych"

builder = Psych::TreeBuilder.new
v = Psych::Visitors::YAMLTree.create({}, builder)
v.start
builder.start_document([], [], false)
v.visit_Array([1, true])
builder.end_document(true)
builder.start_document([], [], false)
v.visit_Hash({"n" => nil})
builder.end_document(true)
builder.start_document([], [], false)
v.visit_Float(1.25)
builder.end_document(true)
builder.start_document([], [], false)
v.visit_Integer(-4)
builder.end_document(true)
builder.start_document([], [], false)
v.visit_TrueClass(true)
builder.end_document(true)
builder.start_document([], [], false)
v.visit_FalseClass(false)
builder.end_document(true)
builder.start_document([], [], false)
v.visit_NilClass(nil)
builder.end_document(true)
builder.start_document([], [], false)
v.visit_String("42")
builder.end_document(true)
builder.start_document([], [], false)
v.visit_Symbol(:key)
builder.end_document(true)
v.finish
p [:serialized, v.tree.yaml]
