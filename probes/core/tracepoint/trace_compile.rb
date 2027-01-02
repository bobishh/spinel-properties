# targets: TracePoint#eval_script TracePoint#instruction_sequence TracePoint.trace TracePoint.allow_reentry RubyVM.keep_script_lines= RubyVM::InstructionSequence.compile_option=
keep=RubyVM.keep_script_lines
options=RubyVM::InstructionSequence.compile_option
events=[]
begin
  RubyVM.keep_script_lines=true
  RubyVM::InstructionSequence.compile_option=options
  tp=TracePoint.trace(:script_compiled) do |point|
    x=TracePoint.allow_reentry { :safe }
    events << [point.eval_script,point.instruction_sequence.class,x]
  end
  p eval("6 * 7")
ensure
  tp.disable if tp
  RubyVM.keep_script_lines=keep
end
p events
