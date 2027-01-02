# targets: ReplTypeCompletor::TypeAnalyzer#assign_numbered_parameters ReplTypeCompletor::TypeAnalyzer#assign_parameters ReplTypeCompletor::TypeAnalyzer#assign_required_parameter ReplTypeCompletor::TypeAnalyzer#class_or_value_to_instance ReplTypeCompletor::TypeAnalyzer#const_path_write ReplTypeCompletor::TypeAnalyzer#evaluate_and_or ReplTypeCompletor::TypeAnalyzer#evaluate_call_node_arguments ReplTypeCompletor::TypeAnalyzer#evaluate_call_write ReplTypeCompletor::TypeAnalyzer#evaluate_case_in_condition ReplTypeCompletor::TypeAnalyzer#evaluate_case_when_condition ReplTypeCompletor::TypeAnalyzer#evaluate_class_module ReplTypeCompletor::TypeAnalyzer#evaluate_constant_node_info ReplTypeCompletor::TypeAnalyzer#evaluate_hash ReplTypeCompletor::TypeAnalyzer#evaluate_jump ReplTypeCompletor::TypeAnalyzer#evaluate_list_splat_items ReplTypeCompletor::TypeAnalyzer#evaluate_match_pattern ReplTypeCompletor::TypeAnalyzer#evaluate_multi_write ReplTypeCompletor::TypeAnalyzer#evaluate_multi_write_receiver ReplTypeCompletor::TypeAnalyzer#evaluate_write ReplTypeCompletor::TypeAnalyzer#method_call ReplTypeCompletor::TypeAnalyzer#partition_to_array ReplTypeCompletor::TypeAnalyzer#sized_splat
require "rubygems"
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
require "repl_type_completor"

def sample(source, kind, complete = true)
  parsed = Prism.parse(source)
  raise source unless parsed.success? == complete
  program = parsed.value
  nodes = [program]
  nodes.each { |node| nodes.concat(node.compact_child_nodes) }
  scope = ReplTypeCompletor::Scope.from_binding(binding, program.locals)
  target = ReplTypeCompletor::TypeAnalyzer::DigTarget.new(nodes, nil) {}
  analyzer = ReplTypeCompletor::TypeAnalyzer.new(target)
  node = nodes.find { |candidate| candidate.type == kind }
  raise source unless node
  [analyzer, node, scope]
end

types = ReplTypeCompletor::Types
analyzer, node, scope = sample("def demo(first, second, label:); first; end", :parameters_node)
analyzer.assign_parameters(node, scope, [types::STRING, types::INTEGER], {"label" => types::SYMBOL})
p [:parameters, scope["first"].inspect, scope["second"].inspect, scope["label"].inspect]
analyzer.assign_required_parameter(node.requireds.first, types::FLOAT, scope)
p [:required, scope["first"].inspect]
analyzer.assign_numbered_parameters(2, scope, [types::SYMBOL, types::INTEGER], {})
p [:numbered, scope["_1"].inspect, scope["_2"].inspect]

analyzer, node, scope = sample("Object::String", :constant_path_node)
type, receiver, parent, name = analyzer.evaluate_constant_node_info(node, scope)
p [:constant, type.inspect, receiver.inspect, parent, name]
p [:instance, analyzer.class_or_value_to_instance(type).inspect]
p [:call, analyzer.method_call(types::INTEGER, :to_s, [], nil, nil, scope).inspect]
analyzer.const_path_write(receiver, "FixtureValue", types::SYMBOL, scope)
p [:written, scope.get_const(Object, ["FixtureValue"]).inspect]

analyzer, node, scope = sample("1 && 'a'", :and_node)
p [:condition, analyzer.evaluate_and_or(node, scope, and_op: true).inspect]
analyzer, node, scope = sample("f(1, label: :two)", :call_node)
args, keywords, symbol, block = analyzer.evaluate_call_node_arguments(node, scope)
p [:arguments, args.map(&:inspect), keywords.transform_values(&:inspect), symbol, block]
analyzer, node, scope = sample("obj.value += 2", :call_operator_write_node)
p [:operator, analyzer.evaluate_call_write(node, scope, :operator, node.write_name).inspect]
analyzer, node, scope = sample("case 1; in Integer => value; value; end", :in_node)
p [:in, analyzer.evaluate_case_in_condition(types::INTEGER, node, scope).inspect]
analyzer, node, scope = sample("case 1; when 1; true; end", :when_node)
p [:when, analyzer.evaluate_case_when_condition(node, scope).inspect]
analyzer, node, scope = sample("module Demo; A = 2; end", :module_node)
p [:module, analyzer.evaluate_class_module(node, scope, false).inspect]
analyzer, node, scope = sample("{value: 3}", :hash_node)
p [:hash, analyzer.evaluate_hash(node, scope).inspect]
analyzer, node, scope = sample("while true; break 2; end", :break_node)
p [:break, analyzer.evaluate_jump(node, scope, :break).inspect, scope.terminated?]
analyzer, node, scope = sample("[1, *['a']]", :array_node)
p [:list, analyzer.evaluate_list_splat_items(node.elements, scope).inspect]
analyzer, node, scope = sample("1 => item", :match_required_node)
analyzer.evaluate_match_pattern(types::INTEGER, node.pattern, scope)
p [:match, scope["item"].inspect]

analyzer, node, scope = sample("one, two = 1, 'a'", :multi_write_node)
analyzer.evaluate_multi_write(node, [types::INTEGER, types::STRING], scope, {})
p [:multi, scope["one"].inspect, scope["two"].inspect]
analyzer.evaluate_write(node.lefts.first, types::FLOAT, scope, {})
p [:single, scope["one"].inspect]
analyzer, node, scope = sample("self.value, item = 1, 2", :multi_write_node)
receivers = {}
analyzer.evaluate_multi_write_receiver(node, scope, receivers)
p [:receivers, receivers.values.map(&:inspect)]
array = types.array_of(types::STRING)
p [:partition, analyzer.partition_to_array(array, :to_ary).map(&:inspect)]
p [:splat, analyzer.sized_splat(array, :to_ary, 2).map(&:inspect)]
