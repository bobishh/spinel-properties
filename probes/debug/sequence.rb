# targets: RubyVM::InstructionSequence#first_line RubyVM::InstructionSequence#last_line RubyVM::InstructionSequence#parameters_symbols RubyVM::InstructionSequence#traceable_lines_norec RubyVM::InstructionSequence#traceable_lines_rec RubyVM::InstructionSequence#type
require "debug/session"
raise "unexpected session" if defined?(DEBUGGER__::SESSION)

unit = RubyVM::InstructionSequence.compile("def example(x)\n  x\nend")
p [unit.type, unit.first_line, unit.last_line, unit.parameters_symbols]
unit.each_child do |child|
  p [child.type, child.first_line, child.last_line, child.parameters_symbols]
end
outer = {}
all = {}
unit.traceable_lines_norec(outer)
unit.traceable_lines_rec(all)
p [outer.sort, all.sort]
raise "unexpected session" if defined?(DEBUGGER__::SESSION)
