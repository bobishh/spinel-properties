# targets: Prism::LambdaNode#=== Prism::LambdaNode#accept Prism::LambdaNode#body Prism::LambdaNode#child_nodes Prism::LambdaNode#closing Prism::LambdaNode#closing_loc Prism::LambdaNode#comment_targets Prism::LambdaNode#compact_child_nodes Prism::LambdaNode#copy Prism::LambdaNode#deconstruct Prism::LambdaNode#deconstruct_keys Prism::LambdaNode#each_child_node Prism::LambdaNode#inspect Prism::LambdaNode#locals Prism::LambdaNode#opening Prism::LambdaNode#opening_loc Prism::LambdaNode#operator Prism::LambdaNode#operator_loc Prism::LambdaNode#parameters Prism::LambdaNode#save_closing_loc Prism::LambdaNode#save_opening_loc Prism::LambdaNode#save_operator_loc Prism::LambdaNode#type Prism::LambdaNode.type Prism::BlockParametersNode#=== Prism::BlockParametersNode#accept Prism::BlockParametersNode#child_nodes Prism::BlockParametersNode#closing Prism::BlockParametersNode#closing_loc Prism::BlockParametersNode#comment_targets Prism::BlockParametersNode#compact_child_nodes Prism::BlockParametersNode#copy Prism::BlockParametersNode#deconstruct Prism::BlockParametersNode#deconstruct_keys Prism::BlockParametersNode#each_child_node Prism::BlockParametersNode#inspect Prism::BlockParametersNode#locals Prism::BlockParametersNode#opening Prism::BlockParametersNode#opening_loc Prism::BlockParametersNode#parameters Prism::BlockParametersNode#save_closing_loc Prism::BlockParametersNode#save_opening_loc Prism::BlockParametersNode#type Prism::BlockParametersNode.type Prism::BlockNode#=== Prism::BlockNode#accept Prism::BlockNode#body Prism::BlockNode#child_nodes Prism::BlockNode#closing Prism::BlockNode#closing_loc Prism::BlockNode#comment_targets Prism::BlockNode#compact_child_nodes Prism::BlockNode#copy Prism::BlockNode#deconstruct Prism::BlockNode#deconstruct_keys Prism::BlockNode#each_child_node Prism::BlockNode#inspect Prism::BlockNode#locals Prism::BlockNode#opening Prism::BlockNode#opening_loc Prism::BlockNode#parameters Prism::BlockNode#save_closing_loc Prism::BlockNode#save_opening_loc Prism::BlockNode#type Prism::BlockNode.type Prism::BlockLocalVariableNode#=== Prism::BlockLocalVariableNode#accept Prism::BlockLocalVariableNode#child_nodes Prism::BlockLocalVariableNode#comment_targets Prism::BlockLocalVariableNode#compact_child_nodes Prism::BlockLocalVariableNode#copy Prism::BlockLocalVariableNode#deconstruct Prism::BlockLocalVariableNode#deconstruct_keys Prism::BlockLocalVariableNode#each_child_node Prism::BlockLocalVariableNode#inspect Prism::BlockLocalVariableNode#name Prism::BlockLocalVariableNode#repeated_parameter? Prism::BlockLocalVariableNode#type Prism::BlockLocalVariableNode.type Prism::LocalVariableWriteNode#=== Prism::LocalVariableWriteNode#accept Prism::LocalVariableWriteNode#child_nodes Prism::LocalVariableWriteNode#comment_targets Prism::LocalVariableWriteNode#compact_child_nodes Prism::LocalVariableWriteNode#copy Prism::LocalVariableWriteNode#deconstruct Prism::LocalVariableWriteNode#deconstruct_keys Prism::LocalVariableWriteNode#depth Prism::LocalVariableWriteNode#each_child_node Prism::LocalVariableWriteNode#inspect Prism::LocalVariableWriteNode#name Prism::LocalVariableWriteNode#name_loc Prism::LocalVariableWriteNode#operator Prism::LocalVariableWriteNode#operator_loc Prism::LocalVariableWriteNode#save_name_loc Prism::LocalVariableWriteNode#save_operator_loc Prism::LocalVariableWriteNode#type Prism::LocalVariableWriteNode#value Prism::LocalVariableWriteNode.type Prism::NumberedParametersNode#=== Prism::NumberedParametersNode#accept Prism::NumberedParametersNode#child_nodes Prism::NumberedParametersNode#comment_targets Prism::NumberedParametersNode#compact_child_nodes Prism::NumberedParametersNode#copy Prism::NumberedParametersNode#deconstruct Prism::NumberedParametersNode#deconstruct_keys Prism::NumberedParametersNode#each_child_node Prism::NumberedParametersNode#inspect Prism::NumberedParametersNode#maximum Prism::NumberedParametersNode#type Prism::NumberedParametersNode.type Prism::ItParametersNode#=== Prism::ItParametersNode#accept Prism::ItParametersNode#child_nodes Prism::ItParametersNode#comment_targets Prism::ItParametersNode#compact_child_nodes Prism::ItParametersNode#copy Prism::ItParametersNode#deconstruct Prism::ItParametersNode#deconstruct_keys Prism::ItParametersNode#each_child_node Prism::ItParametersNode#inspect Prism::ItParametersNode#type Prism::ItParametersNode.type Prism::ItLocalVariableReadNode#=== Prism::ItLocalVariableReadNode#accept Prism::ItLocalVariableReadNode#child_nodes Prism::ItLocalVariableReadNode#comment_targets Prism::ItLocalVariableReadNode#compact_child_nodes Prism::ItLocalVariableReadNode#copy Prism::ItLocalVariableReadNode#deconstruct Prism::ItLocalVariableReadNode#deconstruct_keys Prism::ItLocalVariableReadNode#each_child_node Prism::ItLocalVariableReadNode#inspect Prism::ItLocalVariableReadNode#type Prism::ItLocalVariableReadNode.type
require "prism"

def describe(value)
  case value
  when Prism::Node
    [value.type, value.start_offset, value.end_offset]
  when Prism::Location
    [value.start_offset, value.end_offset, value.slice]
  when Array
    value.map { |item| describe(item) }
  else
    value
  end
end

def observe(node, expected)
  copy = node.copy
  rebuilt = node.accept(Prism::MutationCompiler.new)
  p [:node, expected, node.type, node.slice, node.inspect.lines.first.chomp]
  p [:structure, copy.equal?(node), node === copy, node === rebuilt, node === nil, node.deconstruct_keys(nil).keys]
  children = []
  node.each_child_node { |child| children << child.type }
  p [:children, describe(node.child_nodes), children, node.compact_child_nodes.map(&:type), node.deconstruct == node.child_nodes]
  p [:comments, describe(node.comment_targets)]
end

def span(entry)
  [entry.start_offset, entry.end_offset] if entry
end

code = "->(x, y) { x + y }"
parsed = Prism.parse(code)
p [:parse, code, parsed.success?, parsed.errors.map(&:type)]
root = parsed.value
repo = Prism::Relocation.string(code).offsets
n = root.breadth_first_search { |item| item.type == :lambda_node }
observe(n, Prism::LambdaNode.type)
p [:fields, :lambda_node, {body: describe(n.body), closing: describe(n.closing), closing_loc: describe(n.closing_loc), locals: describe(n.locals)}]
p [:fields, :lambda_node, {opening: describe(n.opening), opening_loc: describe(n.opening_loc), operator: describe(n.operator), operator_loc: describe(n.operator_loc)}]
p [:fields, :lambda_node, {parameters: describe(n.parameters), save_closing_loc: span(n.save_closing_loc(repo)), save_opening_loc: span(n.save_opening_loc(repo)), save_operator_loc: span(n.save_operator_loc(repo))}]
n = root.breadth_first_search { |item| item.type == :block_parameters_node }
observe(n, Prism::BlockParametersNode.type)
p [:fields, :block_parameters_node, {closing: describe(n.closing), closing_loc: describe(n.closing_loc), locals: describe(n.locals), opening: describe(n.opening)}]
p [:fields, :block_parameters_node, {opening_loc: describe(n.opening_loc), parameters: describe(n.parameters), save_closing_loc: span(n.save_closing_loc(repo)), save_opening_loc: span(n.save_opening_loc(repo))}]

code = "items.each do |x; tmp| tmp = x; end"
parsed = Prism.parse(code)
p [:parse, code, parsed.success?, parsed.errors.map(&:type)]
root = parsed.value
repo = Prism::Relocation.string(code).offsets
n = root.breadth_first_search { |item| item.type == :block_node }
observe(n, Prism::BlockNode.type)
p [:fields, :block_node, {body: describe(n.body), closing: describe(n.closing), closing_loc: describe(n.closing_loc), locals: describe(n.locals)}]
p [:fields, :block_node, {opening: describe(n.opening), opening_loc: describe(n.opening_loc), parameters: describe(n.parameters), save_closing_loc: span(n.save_closing_loc(repo))}]
p [:fields, :block_node, {save_opening_loc: span(n.save_opening_loc(repo))}]
n = root.breadth_first_search { |item| item.type == :block_local_variable_node }
observe(n, Prism::BlockLocalVariableNode.type)
p [:fields, :block_local_variable_node, {name: describe(n.name), repeated_parameter?: describe(n.repeated_parameter?)}]
n = root.breadth_first_search { |item| item.type == :local_variable_write_node }
observe(n, Prism::LocalVariableWriteNode.type)
p [:fields, :local_variable_write_node, {depth: describe(n.depth), name: describe(n.name), name_loc: describe(n.name_loc), operator: describe(n.operator)}]
p [:fields, :local_variable_write_node, {operator_loc: describe(n.operator_loc), save_name_loc: span(n.save_name_loc(repo)), save_operator_loc: span(n.save_operator_loc(repo)), value: describe(n.value)}]

code = "items.map { _1 + _2 }"
parsed = Prism.parse(code)
p [:parse, code, parsed.success?, parsed.errors.map(&:type)]
root = parsed.value
n = root.breadth_first_search { |item| item.type == :numbered_parameters_node }
observe(n, Prism::NumberedParametersNode.type)
p [:fields, :numbered_parameters_node, {maximum: describe(n.maximum)}]

code = "items.map { it * 2 }"
parsed = Prism.parse(code)
p [:parse, code, parsed.success?, parsed.errors.map(&:type)]
root = parsed.value
n = root.breadth_first_search { |item| item.type == :it_parameters_node }
observe(n, Prism::ItParametersNode.type)
n = root.breadth_first_search { |item| item.type == :it_local_variable_read_node }
observe(n, Prism::ItLocalVariableReadNode.type)
