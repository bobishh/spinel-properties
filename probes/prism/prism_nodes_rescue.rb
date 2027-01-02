# targets: Prism::BeginNode#=== Prism::BeginNode#accept Prism::BeginNode#begin_keyword Prism::BeginNode#begin_keyword_loc Prism::BeginNode#child_nodes Prism::BeginNode#comment_targets Prism::BeginNode#compact_child_nodes Prism::BeginNode#copy Prism::BeginNode#deconstruct Prism::BeginNode#deconstruct_keys Prism::BeginNode#each_child_node Prism::BeginNode#else_clause Prism::BeginNode#end_keyword Prism::BeginNode#end_keyword_loc Prism::BeginNode#ensure_clause Prism::BeginNode#inspect Prism::BeginNode#rescue_clause Prism::BeginNode#save_begin_keyword_loc Prism::BeginNode#save_end_keyword_loc Prism::BeginNode#statements Prism::BeginNode#type Prism::BeginNode.type Prism::RescueNode#=== Prism::RescueNode#accept Prism::RescueNode#child_nodes Prism::RescueNode#comment_targets Prism::RescueNode#compact_child_nodes Prism::RescueNode#consequent Prism::RescueNode#copy Prism::RescueNode#deconstruct Prism::RescueNode#deconstruct_keys Prism::RescueNode#each_child_node Prism::RescueNode#exceptions Prism::RescueNode#inspect Prism::RescueNode#keyword Prism::RescueNode#keyword_loc Prism::RescueNode#operator Prism::RescueNode#operator_loc Prism::RescueNode#reference Prism::RescueNode#save_keyword_loc Prism::RescueNode#save_operator_loc Prism::RescueNode#save_then_keyword_loc Prism::RescueNode#statements Prism::RescueNode#subsequent Prism::RescueNode#then_keyword Prism::RescueNode#then_keyword_loc Prism::RescueNode#type Prism::RescueNode.type Prism::EnsureNode#=== Prism::EnsureNode#accept Prism::EnsureNode#child_nodes Prism::EnsureNode#comment_targets Prism::EnsureNode#compact_child_nodes Prism::EnsureNode#copy Prism::EnsureNode#deconstruct Prism::EnsureNode#deconstruct_keys Prism::EnsureNode#each_child_node Prism::EnsureNode#end_keyword Prism::EnsureNode#end_keyword_loc Prism::EnsureNode#ensure_keyword Prism::EnsureNode#ensure_keyword_loc Prism::EnsureNode#inspect Prism::EnsureNode#save_end_keyword_loc Prism::EnsureNode#save_ensure_keyword_loc Prism::EnsureNode#statements Prism::EnsureNode#type Prism::EnsureNode.type Prism::RetryNode#=== Prism::RetryNode#accept Prism::RetryNode#child_nodes Prism::RetryNode#comment_targets Prism::RetryNode#compact_child_nodes Prism::RetryNode#copy Prism::RetryNode#deconstruct Prism::RetryNode#deconstruct_keys Prism::RetryNode#each_child_node Prism::RetryNode#inspect Prism::RetryNode#type Prism::RetryNode.type Prism::RescueModifierNode#=== Prism::RescueModifierNode#accept Prism::RescueModifierNode#child_nodes Prism::RescueModifierNode#comment_targets Prism::RescueModifierNode#compact_child_nodes Prism::RescueModifierNode#copy Prism::RescueModifierNode#deconstruct Prism::RescueModifierNode#deconstruct_keys Prism::RescueModifierNode#each_child_node Prism::RescueModifierNode#expression Prism::RescueModifierNode#inspect Prism::RescueModifierNode#keyword Prism::RescueModifierNode#keyword_loc Prism::RescueModifierNode#rescue_expression Prism::RescueModifierNode#save_keyword_loc Prism::RescueModifierNode#type Prism::RescueModifierNode.type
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

code = "begin; run; rescue E, F => e; retry; else; ok; ensure; done; end"
parsed = Prism.parse(code)
p [:parse, code, parsed.success?, parsed.errors.map(&:type)]
root = parsed.value
repo = Prism::Relocation.string(code).offsets
n = root.breadth_first_search { |item| item.type == :begin_node }
observe(n, Prism::BeginNode.type)
p [:fields, :begin_node, {begin_keyword: describe(n.begin_keyword), begin_keyword_loc: describe(n.begin_keyword_loc), else_clause: describe(n.else_clause), end_keyword: describe(n.end_keyword)}]
p [:fields, :begin_node, {end_keyword_loc: describe(n.end_keyword_loc), ensure_clause: describe(n.ensure_clause), rescue_clause: describe(n.rescue_clause), save_begin_keyword_loc: span(n.save_begin_keyword_loc(repo))}]
p [:fields, :begin_node, {save_end_keyword_loc: span(n.save_end_keyword_loc(repo)), statements: describe(n.statements)}]
n = root.breadth_first_search { |item| item.type == :rescue_node }
observe(n, Prism::RescueNode.type)
p [:fields, :rescue_node, {consequent: describe(n.consequent), exceptions: describe(n.exceptions), keyword: describe(n.keyword), keyword_loc: describe(n.keyword_loc)}]
p [:fields, :rescue_node, {operator: describe(n.operator), operator_loc: describe(n.operator_loc), reference: describe(n.reference), save_keyword_loc: span(n.save_keyword_loc(repo))}]
p [:fields, :rescue_node, {save_operator_loc: span(n.save_operator_loc(repo)), save_then_keyword_loc: span(n.save_then_keyword_loc(repo)), statements: describe(n.statements), subsequent: describe(n.subsequent)}]
p [:fields, :rescue_node, {then_keyword: describe(n.then_keyword), then_keyword_loc: describe(n.then_keyword_loc)}]
n = root.breadth_first_search { |item| item.type == :ensure_node }
observe(n, Prism::EnsureNode.type)
p [:fields, :ensure_node, {end_keyword: describe(n.end_keyword), end_keyword_loc: describe(n.end_keyword_loc), ensure_keyword: describe(n.ensure_keyword), ensure_keyword_loc: describe(n.ensure_keyword_loc)}]
p [:fields, :ensure_node, {save_end_keyword_loc: span(n.save_end_keyword_loc(repo)), save_ensure_keyword_loc: span(n.save_ensure_keyword_loc(repo)), statements: describe(n.statements)}]
n = root.breadth_first_search { |item| item.type == :retry_node }
observe(n, Prism::RetryNode.type)

code = "run rescue fallback"
parsed = Prism.parse(code)
p [:parse, code, parsed.success?, parsed.errors.map(&:type)]
root = parsed.value
repo = Prism::Relocation.string(code).offsets
n = root.breadth_first_search { |item| item.type == :rescue_modifier_node }
observe(n, Prism::RescueModifierNode.type)
p [:fields, :rescue_modifier_node, {expression: describe(n.expression), keyword: describe(n.keyword), keyword_loc: describe(n.keyword_loc), rescue_expression: describe(n.rescue_expression)}]
p [:fields, :rescue_modifier_node, {save_keyword_loc: span(n.save_keyword_loc(repo))}]
