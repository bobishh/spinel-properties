# targets: RubyVM::InstructionSequence.compile_parsey RubyVM::InstructionSequence.compile_prism RubyVM::InstructionSequence.compile_file RubyVM::InstructionSequence.compile_file_prism
vm = RubyVM::InstructionSequence
src = "1 + 2"
File.write("owned_sequence.rb", src)
p [:sources, vm.compile_parsey(src).eval, vm.compile_prism(src).eval]
p [:files, vm.compile_file("owned_sequence.rb").eval, vm.compile_file_prism("owned_sequence.rb").eval]
begin
  vm.compile_file("absent_sequence.rb")
rescue Errno::ENOENT => e
  p [:absent, e.class]
end
