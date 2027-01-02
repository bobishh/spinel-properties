# targets: RubyVM::AbstractSyntaxTree.of RubyVM::AbstractSyntaxTree.node_id_for_backtrace_location RubyVM::InstructionSequence.of RubyVM::InstructionSequence.disasm RubyVM::InstructionSequence.disassemble
def vm_fixture_method(x)
  loc = caller_locations(0, 1).first
  p [:frame, RubyVM::AbstractSyntaxTree.node_id_for_backtrace_location(loc).is_a?(Integer)]
  x + 1
end
m = method(:vm_fixture_method)
p [:result, m.call(4)]
begin
  p [:tree, RubyVM::AbstractSyntaxTree.of(m)&.type]
rescue RuntimeError => e
  p [:unsupported_parser, e.class]
end
p [:native, RubyVM::AbstractSyntaxTree.of("x".method(:length))]
p [:sequence, RubyVM::InstructionSequence.of(m).label, RubyVM::InstructionSequence.of("x".method(:length))]
p [:text, RubyVM::InstructionSequence.disasm(m).include?("vm_fixture_method"), RubyVM::InstructionSequence.disassemble(m) == RubyVM::InstructionSequence.disasm(m)]
