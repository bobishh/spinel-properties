# targets: ReplTypeCompletor::TypeAnalyzer#class_or_value_to_instance ReplTypeCompletor::TypeAnalyzer#evaluate ReplTypeCompletor::TypeAnalyzer#evaluate_and_node ReplTypeCompletor::TypeAnalyzer#evaluate_and_or ReplTypeCompletor::TypeAnalyzer#evaluate_array_node ReplTypeCompletor::TypeAnalyzer#evaluate_begin_node ReplTypeCompletor::TypeAnalyzer#evaluate_break_node ReplTypeCompletor::TypeAnalyzer#evaluate_call_node ReplTypeCompletor::TypeAnalyzer#evaluate_call_node_arguments ReplTypeCompletor::TypeAnalyzer#evaluate_case_in_condition ReplTypeCompletor::TypeAnalyzer#evaluate_case_match_node ReplTypeCompletor::TypeAnalyzer#evaluate_case_node ReplTypeCompletor::TypeAnalyzer#evaluate_case_when_condition ReplTypeCompletor::TypeAnalyzer#evaluate_constant_read_node ReplTypeCompletor::TypeAnalyzer#evaluate_else_node ReplTypeCompletor::TypeAnalyzer#evaluate_embedded_statements_node ReplTypeCompletor::TypeAnalyzer#evaluate_false_node ReplTypeCompletor::TypeAnalyzer#evaluate_flip_flop_node ReplTypeCompletor::TypeAnalyzer#evaluate_for_node ReplTypeCompletor::TypeAnalyzer#evaluate_if_node ReplTypeCompletor::TypeAnalyzer#evaluate_integer_node ReplTypeCompletor::TypeAnalyzer#evaluate_interpolated_match_last_line_node ReplTypeCompletor::TypeAnalyzer#evaluate_jump ReplTypeCompletor::TypeAnalyzer#evaluate_list_splat_items ReplTypeCompletor::TypeAnalyzer#evaluate_local_variable_read_node ReplTypeCompletor::TypeAnalyzer#evaluate_match_last_line_node ReplTypeCompletor::TypeAnalyzer#evaluate_match_pattern ReplTypeCompletor::TypeAnalyzer#evaluate_match_predicate_node ReplTypeCompletor::TypeAnalyzer#evaluate_match_required_node ReplTypeCompletor::TypeAnalyzer#evaluate_match_write_node ReplTypeCompletor::TypeAnalyzer#evaluate_next_node ReplTypeCompletor::TypeAnalyzer#evaluate_nil_node ReplTypeCompletor::TypeAnalyzer#evaluate_or_node ReplTypeCompletor::TypeAnalyzer#evaluate_parentheses_node ReplTypeCompletor::TypeAnalyzer#evaluate_post_execution_node ReplTypeCompletor::TypeAnalyzer#evaluate_pre_execution_node ReplTypeCompletor::TypeAnalyzer#evaluate_program_node ReplTypeCompletor::TypeAnalyzer#evaluate_redo_node ReplTypeCompletor::TypeAnalyzer#evaluate_regular_expression_node ReplTypeCompletor::TypeAnalyzer#evaluate_rescue_modifier_node ReplTypeCompletor::TypeAnalyzer#evaluate_rescue_node ReplTypeCompletor::TypeAnalyzer#evaluate_retry_node ReplTypeCompletor::TypeAnalyzer#evaluate_statements_node ReplTypeCompletor::TypeAnalyzer#evaluate_string_node ReplTypeCompletor::TypeAnalyzer#evaluate_symbol_node ReplTypeCompletor::TypeAnalyzer#evaluate_true_node ReplTypeCompletor::TypeAnalyzer#evaluate_unless_node ReplTypeCompletor::TypeAnalyzer#evaluate_until_node ReplTypeCompletor::TypeAnalyzer#evaluate_while_node ReplTypeCompletor::TypeAnalyzer#evaluate_write ReplTypeCompletor::TypeAnalyzer#method_call
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "repl_type_completor"
m = ReplTypeCompletor
samples = [
  "1 && 2",
  "false || :ok",
  "if true; 1; else; :bad; end",
  "unless false; 2; else; nil; end",
  "while true; break 1; end",
  "until true; next; end",
  "for x in [1, 2]; x; end",
  "case 1; when 1; true; else; false; end",
  "case [1]; in [Integer => n]; n; end",
  "[1] => [n]",
  "[1] in [Integer]",
  "/(?<letter>a)/ =~ 'a'",
  "1 if /abc/",
  "1 if /a\#{1}/",
  "1 if (1..3)",
  "while true; redo; end",
  "begin; 3; rescue ArgumentError; retry; ensure; 2; end",
  "1 rescue 2",
  "BEGIN { 1 }",
  "END { 2 }",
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
