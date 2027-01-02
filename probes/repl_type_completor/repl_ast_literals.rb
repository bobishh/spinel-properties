# targets: ReplTypeCompletor::TypeAnalyzer#evaluate_back_reference_read_node ReplTypeCompletor::TypeAnalyzer#evaluate_defined_node ReplTypeCompletor::TypeAnalyzer#evaluate_embedded_variable_node ReplTypeCompletor::TypeAnalyzer#evaluate_float_node ReplTypeCompletor::TypeAnalyzer#evaluate_hash_node ReplTypeCompletor::TypeAnalyzer#evaluate_imaginary_node ReplTypeCompletor::TypeAnalyzer#evaluate_implicit_node ReplTypeCompletor::TypeAnalyzer#evaluate_instance_variable_read_node ReplTypeCompletor::TypeAnalyzer#evaluate_interpolated_regular_expression_node ReplTypeCompletor::TypeAnalyzer#evaluate_interpolated_string_node ReplTypeCompletor::TypeAnalyzer#evaluate_interpolated_symbol_node ReplTypeCompletor::TypeAnalyzer#evaluate_interpolated_x_string_node ReplTypeCompletor::TypeAnalyzer#evaluate_numbered_reference_read_node ReplTypeCompletor::TypeAnalyzer#evaluate_range_node ReplTypeCompletor::TypeAnalyzer#evaluate_rational_node ReplTypeCompletor::TypeAnalyzer#evaluate_source_encoding_node ReplTypeCompletor::TypeAnalyzer#evaluate_source_file_node ReplTypeCompletor::TypeAnalyzer#evaluate_source_line_node ReplTypeCompletor::TypeAnalyzer#evaluate_x_string_node ReplTypeCompletor::TypeAnalyzer#partition_to_array
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "repl_type_completor"
m = ReplTypeCompletor
samples = [
  "1",
  "1.25",
  "2r",
  "3i",
  ":letter",
  "'a'",
  "%x()",
  "%x(\#{1})",
  "/[abc]/",
  "\"x\#{1}\"",
  "\"x\#@n\"",
  ":\"x\#{2}\"",
  "/a\#{1}/",
  "true",
  "false",
  "self",
  "nil",
  "__FILE__",
  "__LINE__",
  "__ENCODING__",
  "$1",
  "$&",
  "1..5",
  "(1)",
  "defined?(a)",
  "[1, :x, *[3]]",
  "a = 1; {a:, b: 2, **{c: 3}}",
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
