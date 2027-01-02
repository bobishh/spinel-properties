# targets: Prism::ClassVariableAndWriteNode#desugar Prism::ClassVariableOperatorWriteNode#desugar Prism::ClassVariableOrWriteNode#desugar Prism::ConstantAndWriteNode#desugar Prism::ConstantOperatorWriteNode#desugar Prism::ConstantOrWriteNode#desugar Prism::DesugarCompiler#visit_class_variable_and_write_node Prism::DesugarCompiler#visit_class_variable_operator_write_node Prism::DesugarCompiler#visit_class_variable_or_write_node Prism::DesugarCompiler#visit_constant_and_write_node Prism::DesugarCompiler#visit_constant_operator_write_node Prism::DesugarCompiler#visit_constant_or_write_node Prism::DesugarCompiler#visit_global_variable_and_write_node Prism::DesugarCompiler#visit_global_variable_operator_write_node Prism::DesugarCompiler#visit_global_variable_or_write_node Prism::DesugarCompiler#visit_instance_variable_and_write_node Prism::DesugarCompiler#visit_instance_variable_operator_write_node Prism::DesugarCompiler#visit_instance_variable_or_write_node Prism::DesugarCompiler#visit_local_variable_and_write_node Prism::DesugarCompiler#visit_local_variable_operator_write_node Prism::DesugarCompiler#visit_local_variable_or_write_node Prism::GlobalVariableAndWriteNode#desugar Prism::GlobalVariableOperatorWriteNode#desugar Prism::GlobalVariableOrWriteNode#desugar Prism::InstanceVariableAndWriteNode#desugar Prism::InstanceVariableOperatorWriteNode#desugar Prism::InstanceVariableOrWriteNode#desugar Prism::LocalVariableAndWriteNode#desugar Prism::LocalVariableOperatorWriteNode#desugar Prism::LocalVariableOrWriteNode#desugar
require "rubygems"
require "prism"
require "prism/desugar_compiler"
root = Prism.parse("a(1)").value
visitor = Prism::DesugarCompiler.new
code = "@@x &&= 2"
node = Prism.parse(code).value.breadth_first_search { |item| item.type == :class_variable_and_write_node }
p node.desugar.type
p [node.type, visitor.visit_class_variable_and_write_node(node).type]
code = "@@x += 2"
node = Prism.parse(code).value.breadth_first_search { |item| item.type == :class_variable_operator_write_node }
p node.desugar.type
p [node.type, visitor.visit_class_variable_operator_write_node(node).type]
code = "@@x ||= 2"
node = Prism.parse(code).value.breadth_first_search { |item| item.type == :class_variable_or_write_node }
p node.desugar.type
p [node.type, visitor.visit_class_variable_or_write_node(node).type]
code = "CONST &&= 2"
node = Prism.parse(code).value.breadth_first_search { |item| item.type == :constant_and_write_node }
p node.desugar.type
p [node.type, visitor.visit_constant_and_write_node(node).type]
code = "CONST += 2"
node = Prism.parse(code).value.breadth_first_search { |item| item.type == :constant_operator_write_node }
p node.desugar.type
p [node.type, visitor.visit_constant_operator_write_node(node).type]
code = "CONST ||= 2"
node = Prism.parse(code).value.breadth_first_search { |item| item.type == :constant_or_write_node }
p node.desugar.type
p [node.type, visitor.visit_constant_or_write_node(node).type]
code = "$x &&= 2"
node = Prism.parse(code).value.breadth_first_search { |item| item.type == :global_variable_and_write_node }
p node.desugar.type
p [node.type, visitor.visit_global_variable_and_write_node(node).type]
code = "$x += 2"
node = Prism.parse(code).value.breadth_first_search { |item| item.type == :global_variable_operator_write_node }
p node.desugar.type
p [node.type, visitor.visit_global_variable_operator_write_node(node).type]
code = "$x ||= 2"
node = Prism.parse(code).value.breadth_first_search { |item| item.type == :global_variable_or_write_node }
p node.desugar.type
p [node.type, visitor.visit_global_variable_or_write_node(node).type]
code = "@x &&= 2"
node = Prism.parse(code).value.breadth_first_search { |item| item.type == :instance_variable_and_write_node }
p node.desugar.type
p [node.type, visitor.visit_instance_variable_and_write_node(node).type]
code = "@x += 2"
node = Prism.parse(code).value.breadth_first_search { |item| item.type == :instance_variable_operator_write_node }
p node.desugar.type
p [node.type, visitor.visit_instance_variable_operator_write_node(node).type]
code = "@x ||= 2"
node = Prism.parse(code).value.breadth_first_search { |item| item.type == :instance_variable_or_write_node }
p node.desugar.type
p [node.type, visitor.visit_instance_variable_or_write_node(node).type]
code = "x &&= 2"
node = Prism.parse(code).value.breadth_first_search { |item| item.type == :local_variable_and_write_node }
p node.desugar.type
p [node.type, visitor.visit_local_variable_and_write_node(node).type]
code = "x += 2"
node = Prism.parse(code).value.breadth_first_search { |item| item.type == :local_variable_operator_write_node }
p node.desugar.type
p [node.type, visitor.visit_local_variable_operator_write_node(node).type]
code = "x ||= 2"
node = Prism.parse(code).value.breadth_first_search { |item| item.type == :local_variable_or_write_node }
p node.desugar.type
p [node.type, visitor.visit_local_variable_or_write_node(node).type]
