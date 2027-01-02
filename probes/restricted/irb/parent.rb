# targets: IRB::Debug::UI#after_fork_parent
require "irb"
require "debug/session"
require "irb/debug/ui"
module DEBUGGER__
  SESSION=Object.new
  def SESSION.intercept_trap_sigint_end
    p :finished
  end
  def SESSION.active?
    false
  end
end
ui=IRB::Debug::UI.new(nil)
ui.after_fork_parent
p :registered
