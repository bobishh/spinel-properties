# targets: Prism::WhileNode#=== Prism::WhileNode#accept Prism::WhileNode#begin_modifier? Prism::WhileNode#child_nodes Prism::WhileNode#closing Prism::WhileNode#closing_loc Prism::WhileNode#comment_targets Prism::WhileNode#compact_child_nodes Prism::WhileNode#copy Prism::WhileNode#deconstruct Prism::WhileNode#deconstruct_keys Prism::WhileNode#do_keyword Prism::WhileNode#do_keyword_loc Prism::WhileNode#each_child_node Prism::WhileNode#inspect Prism::WhileNode#keyword Prism::WhileNode#keyword_loc Prism::WhileNode#predicate Prism::WhileNode#save_closing_loc Prism::WhileNode#save_do_keyword_loc Prism::WhileNode#save_keyword_loc Prism::WhileNode#statements Prism::WhileNode#type Prism::WhileNode.type Prism::BreakNode#=== Prism::BreakNode#accept Prism::BreakNode#arguments Prism::BreakNode#child_nodes Prism::BreakNode#comment_targets Prism::BreakNode#compact_child_nodes Prism::BreakNode#copy Prism::BreakNode#deconstruct Prism::BreakNode#deconstruct_keys Prism::BreakNode#each_child_node Prism::BreakNode#inspect Prism::BreakNode#keyword Prism::BreakNode#keyword_loc Prism::BreakNode#save_keyword_loc Prism::BreakNode#type Prism::BreakNode.type Prism::UntilNode#=== Prism::UntilNode#accept Prism::UntilNode#begin_modifier? Prism::UntilNode#child_nodes Prism::UntilNode#closing Prism::UntilNode#closing_loc Prism::UntilNode#comment_targets Prism::UntilNode#compact_child_nodes Prism::UntilNode#copy Prism::UntilNode#deconstruct Prism::UntilNode#deconstruct_keys Prism::UntilNode#do_keyword Prism::UntilNode#do_keyword_loc Prism::UntilNode#each_child_node Prism::UntilNode#inspect Prism::UntilNode#keyword Prism::UntilNode#keyword_loc Prism::UntilNode#predicate Prism::UntilNode#save_closing_loc Prism::UntilNode#save_do_keyword_loc Prism::UntilNode#save_keyword_loc Prism::UntilNode#statements Prism::UntilNode#type Prism::UntilNode.type Prism::NextNode#=== Prism::NextNode#accept Prism::NextNode#arguments Prism::NextNode#child_nodes Prism::NextNode#comment_targets Prism::NextNode#compact_child_nodes Prism::NextNode#copy Prism::NextNode#deconstruct Prism::NextNode#deconstruct_keys Prism::NextNode#each_child_node Prism::NextNode#inspect Prism::NextNode#keyword Prism::NextNode#keyword_loc Prism::NextNode#save_keyword_loc Prism::NextNode#type Prism::NextNode.type Prism::ForNode#=== Prism::ForNode#accept Prism::ForNode#child_nodes Prism::ForNode#collection Prism::ForNode#comment_targets Prism::ForNode#compact_child_nodes Prism::ForNode#copy Prism::ForNode#deconstruct Prism::ForNode#deconstruct_keys Prism::ForNode#do_keyword Prism::ForNode#do_keyword_loc Prism::ForNode#each_child_node Prism::ForNode#end_keyword Prism::ForNode#end_keyword_loc Prism::ForNode#for_keyword Prism::ForNode#for_keyword_loc Prism::ForNode#in_keyword Prism::ForNode#in_keyword_loc Prism::ForNode#index Prism::ForNode#inspect Prism::ForNode#save_do_keyword_loc Prism::ForNode#save_end_keyword_loc Prism::ForNode#save_for_keyword_loc Prism::ForNode#save_in_keyword_loc Prism::ForNode#statements Prism::ForNode#type Prism::ForNode.type Prism::RedoNode#=== Prism::RedoNode#accept Prism::RedoNode#child_nodes Prism::RedoNode#comment_targets Prism::RedoNode#compact_child_nodes Prism::RedoNode#copy Prism::RedoNode#deconstruct Prism::RedoNode#deconstruct_keys Prism::RedoNode#each_child_node Prism::RedoNode#inspect Prism::RedoNode#type Prism::RedoNode.type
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

code = "while flag do break 1 end"
parsed = Prism.parse(code)
p [:parse, code, parsed.success?, parsed.errors.map(&:type)]
root = parsed.value
repo = Prism::Relocation.string(code).offsets
n = root.breadth_first_search { |item| item.type == :while_node }
observe(n, Prism::WhileNode.type)
p [:fields, :while_node, {begin_modifier?: describe(n.begin_modifier?), closing: describe(n.closing), closing_loc: describe(n.closing_loc), do_keyword: describe(n.do_keyword)}]
p [:fields, :while_node, {do_keyword_loc: describe(n.do_keyword_loc), keyword: describe(n.keyword), keyword_loc: describe(n.keyword_loc), predicate: describe(n.predicate)}]
p [:fields, :while_node, {save_closing_loc: span(n.save_closing_loc(repo)), save_do_keyword_loc: span(n.save_do_keyword_loc(repo)), save_keyword_loc: span(n.save_keyword_loc(repo)), statements: describe(n.statements)}]
n = root.breadth_first_search { |item| item.type == :break_node }
observe(n, Prism::BreakNode.type)
p [:fields, :break_node, {arguments: describe(n.arguments), keyword: describe(n.keyword), keyword_loc: describe(n.keyword_loc), save_keyword_loc: span(n.save_keyword_loc(repo))}]

code = "until ok do next 2 end"
parsed = Prism.parse(code)
p [:parse, code, parsed.success?, parsed.errors.map(&:type)]
root = parsed.value
repo = Prism::Relocation.string(code).offsets
n = root.breadth_first_search { |item| item.type == :until_node }
observe(n, Prism::UntilNode.type)
p [:fields, :until_node, {begin_modifier?: describe(n.begin_modifier?), closing: describe(n.closing), closing_loc: describe(n.closing_loc), do_keyword: describe(n.do_keyword)}]
p [:fields, :until_node, {do_keyword_loc: describe(n.do_keyword_loc), keyword: describe(n.keyword), keyword_loc: describe(n.keyword_loc), predicate: describe(n.predicate)}]
p [:fields, :until_node, {save_closing_loc: span(n.save_closing_loc(repo)), save_do_keyword_loc: span(n.save_do_keyword_loc(repo)), save_keyword_loc: span(n.save_keyword_loc(repo)), statements: describe(n.statements)}]
n = root.breadth_first_search { |item| item.type == :next_node }
observe(n, Prism::NextNode.type)
p [:fields, :next_node, {arguments: describe(n.arguments), keyword: describe(n.keyword), keyword_loc: describe(n.keyword_loc), save_keyword_loc: span(n.save_keyword_loc(repo))}]

code = "for x in xs do redo if test end"
parsed = Prism.parse(code)
p [:parse, code, parsed.success?, parsed.errors.map(&:type)]
root = parsed.value
repo = Prism::Relocation.string(code).offsets
n = root.breadth_first_search { |item| item.type == :for_node }
observe(n, Prism::ForNode.type)
p [:fields, :for_node, {collection: describe(n.collection), do_keyword: describe(n.do_keyword), do_keyword_loc: describe(n.do_keyword_loc), end_keyword: describe(n.end_keyword)}]
p [:fields, :for_node, {end_keyword_loc: describe(n.end_keyword_loc), for_keyword: describe(n.for_keyword), for_keyword_loc: describe(n.for_keyword_loc), in_keyword: describe(n.in_keyword)}]
p [:fields, :for_node, {in_keyword_loc: describe(n.in_keyword_loc), index: describe(n.index), save_do_keyword_loc: span(n.save_do_keyword_loc(repo)), save_end_keyword_loc: span(n.save_end_keyword_loc(repo))}]
p [:fields, :for_node, {save_for_keyword_loc: span(n.save_for_keyword_loc(repo)), save_in_keyword_loc: span(n.save_in_keyword_loc(repo)), statements: describe(n.statements)}]
n = root.breadth_first_search { |item| item.type == :redo_node }
observe(n, Prism::RedoNode.type)
