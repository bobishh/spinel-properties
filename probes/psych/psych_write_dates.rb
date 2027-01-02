# targets: Psych::Visitors::YAMLTree#visit_Date Psych::Visitors::YAMLTree#visit_DateTime Psych::Visitors::YAMLTree#visit_Time Psych::Visitors::YAMLTree#visit_BigDecimal
require "psych"
require "date"
require "bigdecimal"
builder = Psych::TreeBuilder.new
v = Psych::Visitors::YAMLTree.create({}, builder)
v.start
builder.start_document([], [], false)
v.visit_Date(Date.new(2024, 2, 29))
builder.end_document(true)
builder.start_document([], [], false)
v.visit_DateTime(DateTime.new(2001, 2, 3))
builder.end_document(true)
builder.start_document([], [], false)
v.visit_Time(Time.gm(2020, 1, 1))
builder.end_document(true)
builder.start_document([], [], false)
v.visit_BigDecimal(BigDecimal("2.5"))
builder.end_document(true)
v.finish
p [:serialized, v.tree.yaml]
