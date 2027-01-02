# targets: Prism::MissingNode#=== Prism::MissingNode#accept Prism::MissingNode#child_nodes Prism::MissingNode#comment_targets Prism::MissingNode#compact_child_nodes Prism::MissingNode#copy Prism::MissingNode#deconstruct Prism::MissingNode#deconstruct_keys Prism::MissingNode#each_child_node Prism::MissingNode#inspect Prism::MissingNode#type Prism::MissingNode.type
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

code = "x ="
parsed = Prism.parse(code)
p [:parse, code, parsed.success?, parsed.errors.map(&:type)]
root = parsed.value
n = root.breadth_first_search { |item| item.type == :missing_node }
observe(n, Prism::MissingNode.type)
