# targets: IRB::Context#_set_last_value IRB::Context#eval_history IRB::Context#use_loader IRB::Context#use_loader? IRB::EvalHistory#[] IRB::EvalHistory#inspect IRB::EvalHistory#push IRB::EvalHistory#real_inspect IRB::EvalHistory#size
require "irb"
require "irb/ext/eval_history"
require "irb/ext/use-loader"
history=IRB::EvalHistory.new(2)
history.push(1,"one")
history.push(2,"two")
history.push(3,"three")
p [history[1],history[-1],history.inspect,history.real_inspect.include?("EvalHistory")]
history.size(1)
p history.inspect
context=IRB::Context.allocate
context.instance_variable_set(:@workspace_stack,[binding])
context._set_last_value(7)
p [context.eval_history,context.use_loader,context.use_loader?,context.last_value]
