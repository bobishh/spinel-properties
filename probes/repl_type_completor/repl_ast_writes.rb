# targets: ReplTypeCompletor::TypeAnalyzer#const_path_write ReplTypeCompletor::TypeAnalyzer#evaluate_call_and_write_node ReplTypeCompletor::TypeAnalyzer#evaluate_call_operator_write_node ReplTypeCompletor::TypeAnalyzer#evaluate_call_or_write_node ReplTypeCompletor::TypeAnalyzer#evaluate_call_write ReplTypeCompletor::TypeAnalyzer#evaluate_class_variable_and_write_node ReplTypeCompletor::TypeAnalyzer#evaluate_class_variable_operator_write_node ReplTypeCompletor::TypeAnalyzer#evaluate_class_variable_or_write_node ReplTypeCompletor::TypeAnalyzer#evaluate_class_variable_read_node ReplTypeCompletor::TypeAnalyzer#evaluate_class_variable_write_node ReplTypeCompletor::TypeAnalyzer#evaluate_constant_and_write_node ReplTypeCompletor::TypeAnalyzer#evaluate_constant_operator_write_node ReplTypeCompletor::TypeAnalyzer#evaluate_constant_or_write_node ReplTypeCompletor::TypeAnalyzer#evaluate_constant_path_and_write_node ReplTypeCompletor::TypeAnalyzer#evaluate_constant_path_node ReplTypeCompletor::TypeAnalyzer#evaluate_constant_path_operator_write_node ReplTypeCompletor::TypeAnalyzer#evaluate_constant_path_or_write_node ReplTypeCompletor::TypeAnalyzer#evaluate_constant_path_write_node ReplTypeCompletor::TypeAnalyzer#evaluate_global_variable_and_write_node ReplTypeCompletor::TypeAnalyzer#evaluate_global_variable_operator_write_node ReplTypeCompletor::TypeAnalyzer#evaluate_global_variable_or_write_node ReplTypeCompletor::TypeAnalyzer#evaluate_global_variable_read_node ReplTypeCompletor::TypeAnalyzer#evaluate_global_variable_write_node ReplTypeCompletor::TypeAnalyzer#evaluate_index_and_write_node ReplTypeCompletor::TypeAnalyzer#evaluate_index_operator_write_node ReplTypeCompletor::TypeAnalyzer#evaluate_index_or_write_node ReplTypeCompletor::TypeAnalyzer#evaluate_instance_variable_and_write_node ReplTypeCompletor::TypeAnalyzer#evaluate_instance_variable_operator_write_node ReplTypeCompletor::TypeAnalyzer#evaluate_instance_variable_or_write_node ReplTypeCompletor::TypeAnalyzer#evaluate_instance_variable_write_node ReplTypeCompletor::TypeAnalyzer#evaluate_local_variable_and_write_node ReplTypeCompletor::TypeAnalyzer#evaluate_local_variable_operator_write_node ReplTypeCompletor::TypeAnalyzer#evaluate_local_variable_or_write_node ReplTypeCompletor::TypeAnalyzer#evaluate_missing_node ReplTypeCompletor::TypeAnalyzer#evaluate_multi_target_node ReplTypeCompletor::TypeAnalyzer#evaluate_multi_write ReplTypeCompletor::TypeAnalyzer#evaluate_multi_write_node ReplTypeCompletor::TypeAnalyzer#evaluate_multi_write_receiver ReplTypeCompletor::TypeAnalyzer#evaluate_shareable_constant_node ReplTypeCompletor::TypeAnalyzer#evaluate_splat_node ReplTypeCompletor::TypeAnalyzer#sized_splat
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "repl_type_completor"
m = ReplTypeCompletor
samples = [
  "name = 1; name ||= 3; name &&= 2; name += 1; name",
  "@n = 1; @n ||= 3; @n &&= 2; @n += 1; @n",
  "@@size = 1; @@size ||= 3; @@size &&= 2; @@size += 1; @@size",
  "$synthetic_value = 1; $synthetic_value ||= 3; $synthetic_value &&= 2; $synthetic_value += 1; $synthetic_value",
  "Demo = 1; Demo ||= 3; Demo &&= 2; Demo += 1; Demo",
  "Object::NestedItem = 1; Object::NestedItem ||= 3; Object::NestedItem &&= 2; Object::NestedItem += 1; Object::NestedItem",
  "obj.item = 1; obj.item ||= 3; obj.item &&= 2; obj.item += 1; obj.item",
  "obj[0] = 1; obj[0] ||= 3; obj[0] &&= 2; obj[0] += 1; obj[0]",
  "x, y, *other = 1, 2, 3",
  "x, (y, z) = 1, [2, 3]",
  "x, y",
  "*a",
  "x = ",
  "\# shareable_constant_value: literal\nDemo = [1]",
]
samples.each do |source|
  parsed = Prism.parse(source)
  program = parsed.value
  nodes = [program]
  nodes.each { |node| nodes.concat(node.compact_child_nodes) }
  target = m::TypeAnalyzer::DigTarget.new(nodes, nil) {}
  scope = m::Scope.from_binding(binding, program.locals)
  analyzer = m::TypeAnalyzer.new(target)
  result = analyzer.evaluate(program, scope)
  p [source, parsed.success?, result.inspect]
end
