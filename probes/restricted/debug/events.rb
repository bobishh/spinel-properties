# targets: DEBUGGER__::UI_ServerBase#activate DEBUGGER__::UI_ServerBase#ask DEBUGGER__::UI_ServerBase#deactivate DEBUGGER__::UI_ServerBase#quit DEBUGGER__::UI_ServerBase#setup_interrupt
require "stringio"
module DEBUGGER__
  class UI_Base
  end
end
require "debug/server"
class LocalSink < DEBUGGER__::UI_ServerBase
  def initialize
    super
    @q_ans=["yes"]
    @out=StringIO.new
  end
  def sock
    yield @out
  end
  def trap(*)
    "DEFAULT"
  end
  def accept
    nil
  end
  def completed?
    @reader_thread.join
    !@reader_thread.alive?
  end
end
ui=LocalSink.new
ui.activate(nil)
p ui.completed?
p ui.ask("answer")
p ui.setup_interrupt { :ok }
p ui.quit(1)
ui.deactivate
p ui.completed?
