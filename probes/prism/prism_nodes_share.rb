# targets: Prism::ShareableConstantNode#=== Prism::ShareableConstantNode#accept Prism::ShareableConstantNode#child_nodes Prism::ShareableConstantNode#comment_targets Prism::ShareableConstantNode#compact_child_nodes Prism::ShareableConstantNode#copy Prism::ShareableConstantNode#deconstruct Prism::ShareableConstantNode#deconstruct_keys Prism::ShareableConstantNode#each_child_node Prism::ShareableConstantNode#experimental_copy? Prism::ShareableConstantNode#experimental_everything? Prism::ShareableConstantNode#inspect Prism::ShareableConstantNode#literal? Prism::ShareableConstantNode#type Prism::ShareableConstantNode#write Prism::ShareableConstantNode.type Prism::ConstantWriteNode#=== Prism::ConstantWriteNode#accept Prism::ConstantWriteNode#child_nodes Prism::ConstantWriteNode#comment_targets Prism::ConstantWriteNode#compact_child_nodes Prism::ConstantWriteNode#copy Prism::ConstantWriteNode#deconstruct Prism::ConstantWriteNode#deconstruct_keys Prism::ConstantWriteNode#each_child_node Prism::ConstantWriteNode#full_name Prism::ConstantWriteNode#full_name_parts Prism::ConstantWriteNode#inspect Prism::ConstantWriteNode#name Prism::ConstantWriteNode#name_loc Prism::ConstantWriteNode#operator Prism::ConstantWriteNode#operator_loc Prism::ConstantWriteNode#save_name_loc Prism::ConstantWriteNode#save_operator_loc Prism::ConstantWriteNode#type Prism::ConstantWriteNode#value Prism::ConstantWriteNode.type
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

code = "# shareable_constant_value: literal\nVALUE = [1, 2]"
parsed = Prism.parse(code)
p [:parse, code, parsed.success?, parsed.errors.map(&:type)]
root = parsed.value
repo = Prism::Relocation.string(code).offsets
n = root.breadth_first_search { |item| item.type == :shareable_constant_node }
observe(n, Prism::ShareableConstantNode.type)
p [:fields, :shareable_constant_node, {experimental_copy?: describe(n.experimental_copy?), experimental_everything?: describe(n.experimental_everything?), literal?: describe(n.literal?), write: describe(n.write)}]
n = root.breadth_first_search { |item| item.type == :constant_write_node }
observe(n, Prism::ConstantWriteNode.type)
p [:fields, :constant_write_node, {full_name: describe(n.full_name), full_name_parts: describe(n.full_name_parts), name: describe(n.name), name_loc: describe(n.name_loc)}]
p [:fields, :constant_write_node, {operator: describe(n.operator), operator_loc: describe(n.operator_loc), save_name_loc: span(n.save_name_loc(repo)), save_operator_loc: span(n.save_operator_loc(repo))}]
p [:fields, :constant_write_node, {value: describe(n.value)}]
