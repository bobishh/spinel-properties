# targets: IRB::ReadlineInputMethod#gets IRB::RelineInputMethod#gets IRB::StdioInputMethod#prompting? Reline.readline Reline.readmultiline Reline::Core#readline Reline::Core#readmultiline Reline::LineEditor#finalize Reline::LineEditor#handle_signal Reline::LineEditor#set_signal_handlers
ENV["TERM"] = "dumb"
require "irb"
require "stringio"

class LocalInput < StringIO
  def wait_readable(timeout)
    self
  end
end
raise "dumb terminal required" unless Reline::IOGate.dumb?
Reline.core.config.instance_variable_set(:@test_mode, true)
Reline.input = LocalInput.new("desk\nline\n")
Reline.output = StringIO.new
p [Reline.readline(""), Reline.readmultiline("") { true }]
Reline.input = LocalInput.new("core\nmore\n")
p [Reline.core.readline(""), Reline.core.readmultiline("") { true }]
editor = Reline.core.line_editor
editor.set_signal_handlers
begin
  editor.handle_signal
ensure
  editor.finalize
end
p IRB::StdioInputMethod.allocate.prompting?
IRB::ReadlineInputMethod.const_set(:Readline, Reline)
[IRB::ReadlineInputMethod, IRB::RelineInputMethod].each do |kind|
  reader = kind.allocate
  reader.instance_variable_set(:@stdin, LocalInput.new("sample\n"))
  reader.instance_variable_set(:@stdout, StringIO.new)
  reader.instance_variable_set(:@check_termination_proc, proc { true })
  reader.instance_variable_set(:@line, [])
  reader.instance_variable_set(:@line_no, 0)
  reader.prompt = ""
  p [kind, reader.gets, reader.gets]
end
