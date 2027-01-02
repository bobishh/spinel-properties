# targets: ReplTypeCompletor::Scope#[] ReplTypeCompletor::Scope#[]= ReplTypeCompletor::Scope#base_scope ReplTypeCompletor::Scope#class_variables ReplTypeCompletor::Scope#conditional ReplTypeCompletor::Scope#constants ReplTypeCompletor::Scope#get_const ReplTypeCompletor::Scope#get_cvar ReplTypeCompletor::Scope#global_variables ReplTypeCompletor::Scope#has_own? ReplTypeCompletor::Scope#instance_variables ReplTypeCompletor::Scope#level ReplTypeCompletor::Scope#level_of ReplTypeCompletor::Scope#local_variables ReplTypeCompletor::Scope#merge_jumps ReplTypeCompletor::Scope#mergeable_changes ReplTypeCompletor::Scope#module_nesting ReplTypeCompletor::Scope#mutable? ReplTypeCompletor::Scope#never ReplTypeCompletor::Scope#parent ReplTypeCompletor::Scope#run_branches ReplTypeCompletor::Scope#self_instance_variable_get ReplTypeCompletor::Scope#self_type ReplTypeCompletor::Scope#set_const ReplTypeCompletor::Scope#set_cvar ReplTypeCompletor::Scope#store_jump ReplTypeCompletor::Scope#table_class_variables ReplTypeCompletor::Scope#table_constants ReplTypeCompletor::Scope#table_instance_variables ReplTypeCompletor::Scope#table_module_constants ReplTypeCompletor::Scope#terminate ReplTypeCompletor::Scope#terminate_with ReplTypeCompletor::Scope#terminated? ReplTypeCompletor::Scope#trace? ReplTypeCompletor::Scope#update ReplTypeCompletor::Scope.from_binding
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "repl_type_completor"
m = ReplTypeCompletor
t = m::Types
s = m::Scope.from_binding(binding, [:a])
p [s.mutable?, s.level, s.base_scope.equal?(s.parent), s.module_nesting.last.first, s.self_type.inspect]
s["a"] = t::INTEGER
s["@item"] = t::SYMBOL
s["$sample"] = t::STRING
p [s.has_own?("a"), s.trace?("@item"), s.level_of("a", :lvar), s.mergeable_changes.keys.sort]
p [s.local_variables.include?("a"), s.global_variables.include?("$sample"), s.table_instance_variables, s.instance_variables.include?("@item")]
p s.self_instance_variable_get("@missing").inspect
s.set_const(Object, ["DemoName"], t::STRING)
s.set_cvar(Object, [], "@@demo", t::INTEGER)
p [s.table_constants, s.table_module_constants(Object), s.constants.include?("DemoName"), s.get_const(Object, ["DemoName"]).inspect]
p [s.table_class_variables, s.class_variables.include?("@@demo"), s.get_cvar(Object, [], "@@demo").inspect]
s.run_branches(->(x) { x["a"] = t::SYMBOL }, ->(x) { x["a"] = t::FLOAT })
p s["a"].inspect
s.conditional { |x| x["a"] = t::NIL }
p s["a"].inspect
s.never { |x| x["a"] = t::TRUE }
p s["a"].inspect
child = m::Scope.new(s)
child["a"] = t::STRING
s.update(child)
p s["a"].inspect
jump = m::Scope::BREAK_RESULT
sub = m::Scope.new(s, {jump => t::NIL})
sub.store_jump(jump, t::INTEGER, {})
sub.terminate_with(jump, t::STRING)
sub.merge_jumps
p [sub.terminated?, sub[jump].inspect]
s.terminate
p s.terminated?
