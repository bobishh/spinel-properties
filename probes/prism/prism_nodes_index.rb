# targets: Prism::IndexAndWriteNode#=== Prism::IndexAndWriteNode#accept Prism::IndexAndWriteNode#arguments Prism::IndexAndWriteNode#attribute_write? Prism::IndexAndWriteNode#block Prism::IndexAndWriteNode#call_operator Prism::IndexAndWriteNode#call_operator_loc Prism::IndexAndWriteNode#child_nodes Prism::IndexAndWriteNode#closing Prism::IndexAndWriteNode#closing_loc Prism::IndexAndWriteNode#comment_targets Prism::IndexAndWriteNode#compact_child_nodes Prism::IndexAndWriteNode#copy Prism::IndexAndWriteNode#deconstruct Prism::IndexAndWriteNode#deconstruct_keys Prism::IndexAndWriteNode#each_child_node Prism::IndexAndWriteNode#ignore_visibility? Prism::IndexAndWriteNode#inspect Prism::IndexAndWriteNode#opening Prism::IndexAndWriteNode#opening_loc Prism::IndexAndWriteNode#operator Prism::IndexAndWriteNode#operator_loc Prism::IndexAndWriteNode#receiver Prism::IndexAndWriteNode#safe_navigation? Prism::IndexAndWriteNode#save_call_operator_loc Prism::IndexAndWriteNode#save_closing_loc Prism::IndexAndWriteNode#save_opening_loc Prism::IndexAndWriteNode#save_operator_loc Prism::IndexAndWriteNode#type Prism::IndexAndWriteNode#value Prism::IndexAndWriteNode#variable_call? Prism::IndexAndWriteNode.type Prism::IndexOrWriteNode#=== Prism::IndexOrWriteNode#accept Prism::IndexOrWriteNode#arguments Prism::IndexOrWriteNode#attribute_write? Prism::IndexOrWriteNode#block Prism::IndexOrWriteNode#call_operator Prism::IndexOrWriteNode#call_operator_loc Prism::IndexOrWriteNode#child_nodes Prism::IndexOrWriteNode#closing Prism::IndexOrWriteNode#closing_loc Prism::IndexOrWriteNode#comment_targets Prism::IndexOrWriteNode#compact_child_nodes Prism::IndexOrWriteNode#copy Prism::IndexOrWriteNode#deconstruct Prism::IndexOrWriteNode#deconstruct_keys Prism::IndexOrWriteNode#each_child_node Prism::IndexOrWriteNode#ignore_visibility? Prism::IndexOrWriteNode#inspect Prism::IndexOrWriteNode#opening Prism::IndexOrWriteNode#opening_loc Prism::IndexOrWriteNode#operator Prism::IndexOrWriteNode#operator_loc Prism::IndexOrWriteNode#receiver Prism::IndexOrWriteNode#safe_navigation? Prism::IndexOrWriteNode#save_call_operator_loc Prism::IndexOrWriteNode#save_closing_loc Prism::IndexOrWriteNode#save_opening_loc Prism::IndexOrWriteNode#save_operator_loc Prism::IndexOrWriteNode#type Prism::IndexOrWriteNode#value Prism::IndexOrWriteNode#variable_call? Prism::IndexOrWriteNode.type Prism::IndexOperatorWriteNode#=== Prism::IndexOperatorWriteNode#accept Prism::IndexOperatorWriteNode#arguments Prism::IndexOperatorWriteNode#attribute_write? Prism::IndexOperatorWriteNode#binary_operator Prism::IndexOperatorWriteNode#binary_operator_loc Prism::IndexOperatorWriteNode#block Prism::IndexOperatorWriteNode#call_operator Prism::IndexOperatorWriteNode#call_operator_loc Prism::IndexOperatorWriteNode#child_nodes Prism::IndexOperatorWriteNode#closing Prism::IndexOperatorWriteNode#closing_loc Prism::IndexOperatorWriteNode#comment_targets Prism::IndexOperatorWriteNode#compact_child_nodes Prism::IndexOperatorWriteNode#copy Prism::IndexOperatorWriteNode#deconstruct Prism::IndexOperatorWriteNode#deconstruct_keys Prism::IndexOperatorWriteNode#each_child_node Prism::IndexOperatorWriteNode#ignore_visibility? Prism::IndexOperatorWriteNode#inspect Prism::IndexOperatorWriteNode#opening Prism::IndexOperatorWriteNode#opening_loc Prism::IndexOperatorWriteNode#operator Prism::IndexOperatorWriteNode#operator_loc Prism::IndexOperatorWriteNode#receiver Prism::IndexOperatorWriteNode#safe_navigation? Prism::IndexOperatorWriteNode#save_binary_operator_loc Prism::IndexOperatorWriteNode#save_call_operator_loc Prism::IndexOperatorWriteNode#save_closing_loc Prism::IndexOperatorWriteNode#save_opening_loc Prism::IndexOperatorWriteNode#type Prism::IndexOperatorWriteNode#value Prism::IndexOperatorWriteNode#variable_call? Prism::IndexOperatorWriteNode.type Prism::IndexTargetNode#=== Prism::IndexTargetNode#accept Prism::IndexTargetNode#arguments Prism::IndexTargetNode#attribute_write? Prism::IndexTargetNode#block Prism::IndexTargetNode#child_nodes Prism::IndexTargetNode#closing Prism::IndexTargetNode#closing_loc Prism::IndexTargetNode#comment_targets Prism::IndexTargetNode#compact_child_nodes Prism::IndexTargetNode#copy Prism::IndexTargetNode#deconstruct Prism::IndexTargetNode#deconstruct_keys Prism::IndexTargetNode#each_child_node Prism::IndexTargetNode#ignore_visibility? Prism::IndexTargetNode#inspect Prism::IndexTargetNode#opening Prism::IndexTargetNode#opening_loc Prism::IndexTargetNode#receiver Prism::IndexTargetNode#safe_navigation? Prism::IndexTargetNode#save_closing_loc Prism::IndexTargetNode#save_opening_loc Prism::IndexTargetNode#type Prism::IndexTargetNode#variable_call? Prism::IndexTargetNode.type Prism::MultiTargetNode#=== Prism::MultiTargetNode#accept Prism::MultiTargetNode#child_nodes Prism::MultiTargetNode#comment_targets Prism::MultiTargetNode#compact_child_nodes Prism::MultiTargetNode#copy Prism::MultiTargetNode#deconstruct Prism::MultiTargetNode#deconstruct_keys Prism::MultiTargetNode#each_child_node Prism::MultiTargetNode#inspect Prism::MultiTargetNode#lefts Prism::MultiTargetNode#lparen Prism::MultiTargetNode#lparen_loc Prism::MultiTargetNode#rest Prism::MultiTargetNode#rights Prism::MultiTargetNode#rparen Prism::MultiTargetNode#rparen_loc Prism::MultiTargetNode#save_lparen_loc Prism::MultiTargetNode#save_rparen_loc Prism::MultiTargetNode#type Prism::MultiTargetNode.type Prism::ImplicitRestNode#=== Prism::ImplicitRestNode#accept Prism::ImplicitRestNode#child_nodes Prism::ImplicitRestNode#comment_targets Prism::ImplicitRestNode#compact_child_nodes Prism::ImplicitRestNode#copy Prism::ImplicitRestNode#deconstruct Prism::ImplicitRestNode#deconstruct_keys Prism::ImplicitRestNode#each_child_node Prism::ImplicitRestNode#inspect Prism::ImplicitRestNode#type Prism::ImplicitRestNode.type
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

code = "tab[1, 2] &&= 3"
parsed = Prism.parse(code)
p [:parse, code, parsed.success?, parsed.errors.map(&:type)]
root = parsed.value
repo = Prism::Relocation.string(code).offsets
n = root.breadth_first_search { |item| item.type == :index_and_write_node }
observe(n, Prism::IndexAndWriteNode.type)
p [:fields, :index_and_write_node, {arguments: describe(n.arguments), attribute_write?: describe(n.attribute_write?), block: describe(n.block), call_operator: describe(n.call_operator)}]
p [:fields, :index_and_write_node, {call_operator_loc: describe(n.call_operator_loc), closing: describe(n.closing), closing_loc: describe(n.closing_loc), ignore_visibility?: describe(n.ignore_visibility?)}]
p [:fields, :index_and_write_node, {opening: describe(n.opening), opening_loc: describe(n.opening_loc), operator: describe(n.operator), operator_loc: describe(n.operator_loc)}]
p [:fields, :index_and_write_node, {receiver: describe(n.receiver), safe_navigation?: describe(n.safe_navigation?), save_call_operator_loc: span(n.save_call_operator_loc(repo)), save_closing_loc: span(n.save_closing_loc(repo))}]
p [:fields, :index_and_write_node, {save_opening_loc: span(n.save_opening_loc(repo)), save_operator_loc: span(n.save_operator_loc(repo)), value: describe(n.value), variable_call?: describe(n.variable_call?)}]

code = "tab[1, 2] ||= 3"
parsed = Prism.parse(code)
p [:parse, code, parsed.success?, parsed.errors.map(&:type)]
root = parsed.value
repo = Prism::Relocation.string(code).offsets
n = root.breadth_first_search { |item| item.type == :index_or_write_node }
observe(n, Prism::IndexOrWriteNode.type)
p [:fields, :index_or_write_node, {arguments: describe(n.arguments), attribute_write?: describe(n.attribute_write?), block: describe(n.block), call_operator: describe(n.call_operator)}]
p [:fields, :index_or_write_node, {call_operator_loc: describe(n.call_operator_loc), closing: describe(n.closing), closing_loc: describe(n.closing_loc), ignore_visibility?: describe(n.ignore_visibility?)}]
p [:fields, :index_or_write_node, {opening: describe(n.opening), opening_loc: describe(n.opening_loc), operator: describe(n.operator), operator_loc: describe(n.operator_loc)}]
p [:fields, :index_or_write_node, {receiver: describe(n.receiver), safe_navigation?: describe(n.safe_navigation?), save_call_operator_loc: span(n.save_call_operator_loc(repo)), save_closing_loc: span(n.save_closing_loc(repo))}]
p [:fields, :index_or_write_node, {save_opening_loc: span(n.save_opening_loc(repo)), save_operator_loc: span(n.save_operator_loc(repo)), value: describe(n.value), variable_call?: describe(n.variable_call?)}]

code = "tab[1, 2] -= 1"
parsed = Prism.parse(code)
p [:parse, code, parsed.success?, parsed.errors.map(&:type)]
root = parsed.value
repo = Prism::Relocation.string(code).offsets
n = root.breadth_first_search { |item| item.type == :index_operator_write_node }
observe(n, Prism::IndexOperatorWriteNode.type)
p [:fields, :index_operator_write_node, {arguments: describe(n.arguments), attribute_write?: describe(n.attribute_write?), binary_operator: describe(n.binary_operator), binary_operator_loc: describe(n.binary_operator_loc)}]
p [:fields, :index_operator_write_node, {block: describe(n.block), call_operator: describe(n.call_operator), call_operator_loc: describe(n.call_operator_loc), closing: describe(n.closing)}]
p [:fields, :index_operator_write_node, {closing_loc: describe(n.closing_loc), ignore_visibility?: describe(n.ignore_visibility?), opening: describe(n.opening), opening_loc: describe(n.opening_loc)}]
p [:fields, :index_operator_write_node, {operator: describe(n.operator), operator_loc: describe(n.operator_loc), receiver: describe(n.receiver), safe_navigation?: describe(n.safe_navigation?)}]
p [:fields, :index_operator_write_node, {save_binary_operator_loc: span(n.save_binary_operator_loc(repo)), save_call_operator_loc: span(n.save_call_operator_loc(repo)), save_closing_loc: span(n.save_closing_loc(repo)), save_opening_loc: span(n.save_opening_loc(repo))}]
p [:fields, :index_operator_write_node, {value: describe(n.value), variable_call?: describe(n.variable_call?)}]

code = "tab[1], tab[2] = 2, 3"
parsed = Prism.parse(code)
p [:parse, code, parsed.success?, parsed.errors.map(&:type)]
root = parsed.value
repo = Prism::Relocation.string(code).offsets
n = root.breadth_first_search { |item| item.type == :index_target_node }
observe(n, Prism::IndexTargetNode.type)
p [:fields, :index_target_node, {arguments: describe(n.arguments), attribute_write?: describe(n.attribute_write?), block: describe(n.block), closing: describe(n.closing)}]
p [:fields, :index_target_node, {closing_loc: describe(n.closing_loc), ignore_visibility?: describe(n.ignore_visibility?), opening: describe(n.opening), opening_loc: describe(n.opening_loc)}]
p [:fields, :index_target_node, {receiver: describe(n.receiver), safe_navigation?: describe(n.safe_navigation?), save_closing_loc: span(n.save_closing_loc(repo)), save_opening_loc: span(n.save_opening_loc(repo))}]
p [:fields, :index_target_node, {variable_call?: describe(n.variable_call?)}]

code = "x, (y, *rest, z) = data"
parsed = Prism.parse(code)
p [:parse, code, parsed.success?, parsed.errors.map(&:type)]
root = parsed.value
repo = Prism::Relocation.string(code).offsets
n = root.breadth_first_search { |item| item.type == :multi_target_node }
observe(n, Prism::MultiTargetNode.type)
p [:fields, :multi_target_node, {lefts: describe(n.lefts), lparen: describe(n.lparen), lparen_loc: describe(n.lparen_loc), rest: describe(n.rest)}]
p [:fields, :multi_target_node, {rights: describe(n.rights), rparen: describe(n.rparen), rparen_loc: describe(n.rparen_loc), save_lparen_loc: span(n.save_lparen_loc(repo))}]
p [:fields, :multi_target_node, {save_rparen_loc: span(n.save_rparen_loc(repo))}]

code = "x, = data"
parsed = Prism.parse(code)
p [:parse, code, parsed.success?, parsed.errors.map(&:type)]
root = parsed.value
n = root.breadth_first_search { |item| item.type == :implicit_rest_node }
observe(n, Prism::ImplicitRestNode.type)
