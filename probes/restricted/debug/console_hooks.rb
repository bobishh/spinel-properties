# targets: DEBUGGER__::UI_LocalConsole#activate_sigint DEBUGGER__::UI_LocalConsole#after_fork_parent DEBUGGER__::UI_LocalConsole#deactivate DEBUGGER__::UI_LocalConsole#deactivate_sigint DEBUGGER__::UI_LocalConsole#quit DEBUGGER__::UI_LocalConsole#setup_interrupt
require "debug/client"
module DEBUGGER__
  class UI_Base
  end
  class LocalSession
    def intercept_trap_sigint_start(handler)
      @handler = handler
    end
    def intercept_trap_sigint_end
      old=@handler
      @handler=nil
      old
    end
    def intercept_trap_sigint?
      !@handler.nil?
    end
    def intercept_trap_sigint(value)
      yield
    end
  end
  SESSION=LocalSession.new
end
require "debug/local"
class CapturedEvents < DEBUGGER__::UI_LocalConsole
  def initialize
    @console=Struct.new(:deactivate).new(:closed)
  end
  def trap(signal,handler=nil)
    p [signal,handler]
    "DEFAULT"
  end
  def at_exit(&callback)
    @registered = callback
  end
end
ui=CapturedEvents.new
ui.activate_sigint
p DEBUGGER__::SESSION.intercept_trap_sigint?
ui.deactivate_sigint
p DEBUGGER__::SESSION.intercept_trap_sigint?
ui.setup_interrupt { p :ok }
p ui.after_fork_parent.class
p ui.deactivate
begin
  ui.quit(5) { p :closing }
rescue SystemExit => e
  p e.status
end
