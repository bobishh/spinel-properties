# targets: Psych::Visitors::YAMLTree.create Psych::Visitors::YAMLTree#<< Psych::Visitors::YAMLTree#accept Psych::Visitors::YAMLTree#finish Psych::Visitors::YAMLTree#finished Psych::Visitors::YAMLTree#finished? Psych::Visitors::YAMLTree#push Psych::Visitors::YAMLTree#start Psych::Visitors::YAMLTree#started Psych::Visitors::YAMLTree#started? Psych::Visitors::YAMLTree#tree
require "psych"
builder = Psych::TreeBuilder.new
writer = Psych::Visitors::YAMLTree.create({}, builder)
p [:initial, writer.started, writer.started?, writer.finished, writer.finished?]
writer.start
p [:open, writer.started, writer.started?, writer.finished?]
writer.push(1)
writer << ["two"]
builder.start_document([], [], false)
writer.accept(false)
builder.end_document(true)
writer.finish
p [:closed, writer.finished, writer.finished?, writer.tree.to_ruby]
