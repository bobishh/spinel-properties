# targets: DEBUGGER__.initialize_session DEBUGGER__::Session#activate
require "debug/session"
raise "debugger already started" if defined?(DEBUGGER__::SESSION)
class UnavailableUI
  def activate(session, on_fork:)
    raise IOError, "unavailable fixture"
  end
end
# Avoid the constructor's global hooks. The UI fails before server startup.
class << DEBUGGER__::Session
  def new
    allocate
  end
end
begin
  DEBUGGER__.initialize_session { UnavailableUI.new }
rescue IOError => e
  p [e.class, e.message, DEBUGGER__::SESSION.inspect]
end
begin
  DEBUGGER__::SESSION.activate(UnavailableUI.new)
rescue IOError => e
  p e.class
end
