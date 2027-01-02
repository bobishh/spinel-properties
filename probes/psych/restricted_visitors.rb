# targets: Psych::Visitors::RestrictedYAMLTree#visit_Symbol Psych::Visitors::RestrictedYAMLTree#accept
require "psych"
builder = Psych::TreeBuilder.new
visitor = Psych::Visitors::RestrictedYAMLTree.create({permitted_symbols: [:ok]},builder)
visitor.start
builder.start_document([],[],false)
builder.start_sequence(nil,nil,true,Psych::Nodes::Sequence::FLOW)
visitor.visit_Symbol(:ok)
begin
  visitor.visit_Symbol(:blocked)
rescue Psych::DisallowedClass => error
  p [:symbol,error.class,error.message]
end
begin
  visitor.accept(Time.utc(2020))
rescue Psych::DisallowedClass => error
  p [:time,error.class,error.message]
end
items = [1,2]
visitor.accept(items)
begin
  visitor.accept(items)
rescue Psych::BadAlias => error
  p [:repeated,error.class,error.message]
end
builder.end_sequence
builder.end_document(true)
p [:allowed,visitor.tree.yaml]
