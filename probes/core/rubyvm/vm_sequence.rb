# targets: RubyVM::InstructionSequence.compile RubyVM::InstructionSequence.new RubyVM::InstructionSequence.compile_option RubyVM::InstructionSequence#absolute_path RubyVM::InstructionSequence#base_label RubyVM::InstructionSequence#disasm RubyVM::InstructionSequence#disassemble RubyVM::InstructionSequence#each_child RubyVM::InstructionSequence#eval RubyVM::InstructionSequence#first_lineno RubyVM::InstructionSequence#inspect RubyVM::InstructionSequence#label RubyVM::InstructionSequence#path RubyVM::InstructionSequence#script_lines RubyVM::InstructionSequence#to_a RubyVM::InstructionSequence#trace_points
code = RubyVM::InstructionSequence.compile("[1,2].map { |x| x + 1 }", "sample.rb", "sample.rb", 9)
p [:identity, code.path, code.absolute_path, code.label, code.base_label, code.first_lineno, code.inspect.include?("sample.rb")]
p [:code, code.disasm == code.disassemble, code.script_lines, code.to_a.first, code.trace_points.empty?]
children = []
code.each_child { |child| children << child.first_lineno }
p [:compiled, children, code.eval, RubyVM::InstructionSequence.new("1+2").eval, RubyVM::InstructionSequence.compile_option.class]
begin
  RubyVM::InstructionSequence.compile("1 +")
rescue SyntaxError => e
  p [:bad, e.class]
end
