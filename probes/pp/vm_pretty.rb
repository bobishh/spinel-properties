# targets: RubyVM::AbstractSyntaxTree::Node#pretty_print RubyVM::AbstractSyntaxTree::Node#pretty_print_children
require "pp"
node = RubyVM::AbstractSyntaxTree.parse("v = 7")
out = +""
printer = PP.new(out, 80)
node.pretty_print(printer)
printer.flush
p [:tree, out.include?("SCOPE"), out.include?("LASGN")]
out.clear
node.pretty_print_children(printer)
printer.flush
p [:children, out.include?("LASGN"), out.include?("SCOPE")]
