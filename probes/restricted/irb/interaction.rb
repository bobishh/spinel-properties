# targets: IRB::Debug::UI#activate IRB::Debug::UI#ask IRB::Debug::UI#deactivate IRB::Debug::UI#puts IRB::Debug::UI#quit IRB::Debug::UI#readline IRB::Debug::UI#remote? IRB::Debug::UI#setup_interrupt IRB::Debug::UI#width
require "stringio"
require "irb"
require "debug/session"
require "irb/debug/ui"
module DEBUGGER__
  SESSION=Object.new
  def SESSION.active?
    false
  end
  def SESSION.intercept_trap_sigint(value)
    yield
  end
end
tc=Struct.new(:current_frame).new(Struct.new(:eval_binding).new(nil))
DEBUGGER__::SESSION.instance_variable_set(:@tc,tc)
class ConsoleDemo
  def debug_readline(context)
    nil
  end
end
ui=IRB::Debug::UI.new(ConsoleDemo.new)
p [ui.remote?,ui.activate(nil),ui.deactivate]
def IO.console_size
  [24,0]
end
p ui.width
ui.puts ["a","b"]
ui.setup_interrupt { p :normal }
$stdin=StringIO.new(" ok \n")
p [ui.ask("?"),ui.readline(nil)]
begin
  ui.quit(4) { p :finished }
rescue SystemExit => e
  p e.status
end
