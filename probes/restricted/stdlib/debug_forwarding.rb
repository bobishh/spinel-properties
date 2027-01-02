# targets: DEBUGGER__::ForkInterceptor#_fork DEBUGGER__::ForkInterceptor::DaemonInterceptor#daemon
require "debug/session"
raise "debugger active" if defined?(DEBUGGER__::SESSION)
# Exercise inactive interceptor delegation on a local receiver.
# The superclass chain contains no Process methods.
class RequestRecorder
  def _fork
    [:requested, :fork]
  end
  def daemon(*flags)
    [:requested, :daemon, flags]
  end
end
class InactiveAdapter < RequestRecorder
  prepend DEBUGGER__::ForkInterceptor
  prepend DEBUGGER__::ForkInterceptor::DaemonInterceptor
end
adapter = InactiveAdapter.new
p [adapter._fork, adapter.daemon(false, true)]
