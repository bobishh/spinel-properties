# targets: DEBUGGER__::IrbPatch#evaluate
require "debug/irb_integration"
module DEBUGGER__
  SESSION=Object.new
  def SESSION.restart_all_threads
    p :before
  end
  def SESSION.stop_all_threads
    p :after
  end
end
class LocalInput
  def evaluate(text,line)
    [text,line]
  end
  prepend DEBUGGER__::IrbPatch
end
p LocalInput.new.evaluate("sample",1)
