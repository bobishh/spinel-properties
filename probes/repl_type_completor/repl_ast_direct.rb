# targets: ReplTypeCompletor::TypeAnalyzer#evaluate_reference_read ReplTypeCompletor::TypeAnalyzer#evaluate_while_until ReplTypeCompletor::TypeAnalyzer#evaluate_reference_write ReplTypeCompletor::TypeAnalyzer#evaluate_hash ReplTypeCompletor::TypeAnalyzer#evaluate_keyword_hash_node ReplTypeCompletor::TypeAnalyzer#evaluate_local_variable_write_node ReplTypeCompletor::TypeAnalyzer#evaluate_string_concat_node ReplTypeCompletor::TypeAnalyzer#evaluate_variable_and_write ReplTypeCompletor::TypeAnalyzer#evaluate_variable_operator_write ReplTypeCompletor::TypeAnalyzer#evaluate_variable_or_write ReplTypeCompletor::TypeAnalyzer.calculate_target_type_scope
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "repl_type_completor"
m = ReplTypeCompletor
program = Prism.parse("x = 3; x; x += 2; x &&= 1; x ||= 2; while false; x; end").value
scope = m::Scope.from_binding(binding, program.locals)
analyzer = m::TypeAnalyzer.new(m::TypeAnalyzer::DigTarget.new([], nil) {})
write, read, op, and_op, or_op, loop_node = program.statements.body
p analyzer.evaluate_reference_write(write, scope).inspect
p analyzer.evaluate_reference_read(read, scope).inspect
p analyzer.evaluate_variable_operator_write(op, scope).inspect
p analyzer.evaluate_variable_and_write(and_op, scope).inspect
p analyzer.evaluate_variable_or_write(or_op, scope).inspect
p analyzer.evaluate_while_until(loop_node, scope).inspect
kwargs = Prism.parse("f(a: 1, b: :two)").value.statements.body.first.arguments.arguments.first
p analyzer.evaluate_keyword_hash_node(kwargs, scope).inspect
left, right = Prism.parse("'a'; 'b'").value.statements.body
concat = Struct.new(:left, :right).new(left, right)
p analyzer.evaluate_string_concat_node(concat, scope).inspect
type, region = m::TypeAnalyzer.calculate_target_type_scope(binding, [program, program.statements], read)
p [type.inspect, region.level]
