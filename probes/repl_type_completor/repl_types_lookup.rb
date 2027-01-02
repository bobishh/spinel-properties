# targets: ReplTypeCompletor::Types._match_free_variable ReplTypeCompletor::Types.accessor_method_return_type ReplTypeCompletor::Types.array_of ReplTypeCompletor::Types.class_name_of ReplTypeCompletor::Types.from_rbs_type ReplTypeCompletor::Types.intersect? ReplTypeCompletor::Types.match_free_variables ReplTypeCompletor::Types.method_return_bottom? ReplTypeCompletor::Types.method_return_type ReplTypeCompletor::Types.rbs_absolute_type_name ReplTypeCompletor::Types.rbs_builder ReplTypeCompletor::Types.rbs_load_error ReplTypeCompletor::Types.rbs_load_started? ReplTypeCompletor::Types.rbs_methods ReplTypeCompletor::Types.rbs_search_method ReplTypeCompletor::Types.type_from_object ReplTypeCompletor::Types.union_type_from_objects
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "repl_type_completor"
t = ReplTypeCompletor::Types
p [t.rbs_builder, t.rbs_load_error, t.rbs_load_started?]
p [t.class_name_of(Class.new(Array)), t.rbs_absolute_type_name("Array").to_s]
p [t.rbs_methods(t::STRING, :size, [], nil, false), t.rbs_search_method(String, :size, false), t.method_return_type(t::STRING, :size).inspect]
@label = :x
p t.accessor_method_return_type(t.type_from_object(self), "label").inspect
p [t.union_type_from_objects([1, :x, nil]).inspect, t.array_of(t::INTEGER).inspect, t.intersect?(t::INTEGER, t::OBJECT)]
var = RBS::Types::Variable.new(name: :A, location: nil)
acc = {}
t._match_free_variable([:A], var, t::STRING, acc)
p acc[:A].map(&:inspect)
p t.match_free_variables([:A], [var, var], [t::INTEGER, t::SYMBOL])[:A].inspect
p t.from_rbs_type(var, t::STRING, {A: t::INTEGER}).inspect
p t.method_return_bottom?(RBS::Parser.parse_method_type("() -> bot"))
