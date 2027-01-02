# targets: IRB.irb_abort IRB::Command::Copy#execute IRB::Command::DisableIrb#execute IRB::Command::Edit#execute IRB::Command::ForceExit#execute IRB::Command::IrbInfo#execute IRB::Command::ShowDoc#execute IRB::Irb#debug_readline IRB::Irb#run IRB::Irb#signal_handle
ENV["TERM"] = "dumb"
ENV.delete("VISUAL")
ENV.delete("EDITOR")
require "irb"
require "irb/command/show_doc"
require "irb/command/edit"
require "irb/command/copy"
require "irb/command/irb_info"
require "irb/command/disable_irb"
require "irb/command/force_exit"
require "stringio"

IRB.setup(nil, argv: ["-f", "--noecho", "--prompt", "null"])
class EmptyInput < IRB::InputMethod
  def gets
    nil
  end
  def eof?
    true
  end
  def encoding
    Encoding::UTF_8
  end
end
runner = IRB::Irb.new(nil, EmptyInput.new)
runner.run
ctx = runner.context
p [ctx.io.class, runner.debug_readline(binding)]
runner.instance_variable_set(:@signal_status, :IN_INPUT)
begin
  runner.signal_handle
rescue IRB::RubyLex::TerminateLineInput => e
  p e.class
end
begin
  IRB.irb_abort(runner)
rescue IRB::Abort => e
  p e.class
end

IRB::Command::Edit.new(ctx).execute(__FILE__.inspect)
class SampleManual
  def display_name(name)
    p [:lookup, name]
  end
end
IRB::Command::ShowDoc.const_set(:Ri, SampleManual.new)
IRB::Command::ShowDoc.new(ctx).execute("Array")
copy = IRB::Command::Copy.new(ctx)
def copy.clipboard_available?
  false
end
out, err = StringIO.new, StringIO.new
saved = [$stdout, $stderr]
begin
  $stdout, $stderr = out, err
  copy.execute("")
  IRB::Command::IrbInfo.new(ctx).execute("")
ensure
  $stdout, $stderr = saved
end
p [out.string.include?("Ruby version"), err.string.include?("clipboard")]
p catch(:IRB_EXIT) { IRB::Command::DisableIrb.new(ctx).execute("") }
p catch(:IRB_EXIT) { IRB::Command::ForceExit.new(ctx).execute("") }
