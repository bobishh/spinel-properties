# targets: Psych::Visitors::YAMLTree#visit_Data Psych::Visitors::YAMLTree#visit_Struct Psych::Visitors::YAMLTree#visit_Delegator Psych::Visitors::YAMLTree#visit_BasicObject Psych::Visitors::YAMLTree#visit_Psych_Omap Psych::Visitors::YAMLTree#visit_Psych_Set
require "psych"
require "delegate"
Label = Data.define(:name)
Cell = Struct.new(:value)
class Record < BasicObject
  include ::Kernel
  def marshal_dump
    ["id", 3]
  end
end
builder = Psych::TreeBuilder.new
v = Psych::Visitors::YAMLTree.create({}, builder)
v.start
builder.start_document([], [], false)
v.visit_Data(Label.new("box"))
builder.end_document(true)
builder.start_document([], [], false)
v.visit_Struct(Cell.new(1))
builder.end_document(true)
builder.start_document([], [], false)
v.visit_Delegator(SimpleDelegator.new("box"))
builder.end_document(true)
builder.start_document([], [], false)
v.visit_BasicObject(Record.new)
builder.end_document(true)
builder.start_document([], [], false)
v.visit_Psych_Omap(Psych::Omap["x", 1])
builder.end_document(true)
builder.start_document([], [], false)
v.visit_Psych_Set(Psych::Set["y", true])
builder.end_document(true)
v.finish
p [:serialized, v.tree.yaml]
