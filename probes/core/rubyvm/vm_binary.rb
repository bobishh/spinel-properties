# targets: RubyVM::InstructionSequence#to_binary RubyVM::InstructionSequence.load_from_binary RubyVM::InstructionSequence.load_from_binary_extra_data
vm = RubyVM::InstructionSequence
code = vm.compile("7 + 2")
["", "a\x00b"].each do |tag|
  bytes = code.to_binary(tag)
  p [:copy, vm.load_from_binary_extra_data(bytes), vm.load_from_binary(bytes).eval]
end
