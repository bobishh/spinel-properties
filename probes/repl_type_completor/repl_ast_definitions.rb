# targets: ReplTypeCompletor::TypeAnalyzer#assign_numbered_parameters ReplTypeCompletor::TypeAnalyzer#assign_parameters ReplTypeCompletor::TypeAnalyzer#assign_required_parameter ReplTypeCompletor::TypeAnalyzer#evaluate_alias_global_variable_node ReplTypeCompletor::TypeAnalyzer#evaluate_alias_method_node ReplTypeCompletor::TypeAnalyzer#evaluate_class_module ReplTypeCompletor::TypeAnalyzer#evaluate_class_node ReplTypeCompletor::TypeAnalyzer#evaluate_constant_node_info ReplTypeCompletor::TypeAnalyzer#evaluate_constant_write_node ReplTypeCompletor::TypeAnalyzer#evaluate_def_node ReplTypeCompletor::TypeAnalyzer#evaluate_forwarding_super_node ReplTypeCompletor::TypeAnalyzer#evaluate_it_local_variable_read_node ReplTypeCompletor::TypeAnalyzer#evaluate_lambda_node ReplTypeCompletor::TypeAnalyzer#evaluate_module_node ReplTypeCompletor::TypeAnalyzer#evaluate_return_node ReplTypeCompletor::TypeAnalyzer#evaluate_self_node ReplTypeCompletor::TypeAnalyzer#evaluate_singleton_class_node ReplTypeCompletor::TypeAnalyzer#evaluate_super_node ReplTypeCompletor::TypeAnalyzer#evaluate_undef_node ReplTypeCompletor::TypeAnalyzer#evaluate_yield_node
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "repl_type_completor"
m = ReplTypeCompletor
samples = [
  "module Demo; A = 1; end",
  "class Demo; def f; 1; end; end",
  "class << self; self; end",
  "alias alpha beta",
  "alias $example_one $example_two",
  "undef foo",
  "->(x) { x }",
  "def f(x, y=2, *a, b:, c: 1, **kw, &block); yield(x); return b; end",
  "def f(); super; super(1); end",
  "[1,2].map { _1 }",
  "[1,2].map { it }",
  "'x'.to_s",
  "f(1, a: 2)",
  "-> { it }",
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
