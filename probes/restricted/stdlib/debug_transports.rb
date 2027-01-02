# targets: DEBUGGER__.open DEBUGGER__.open_tcp DEBUGGER__.open_unix DEBUGGER__.start DEBUGGER__::TrapInterceptor#trap
require "debug/session"
require "debug/server"
raise "debugger already started" if defined?(DEBUGGER__::SESSION)
class UICollector
  attr_reader :chosen
  def reset_ui(ui)
    @chosen = ui
  end
end
d = DEBUGGER__
collector = UICollector.new
d.const_set(:SESSION, collector)
d.start(nonstop: true)
d.open(host: "127.0.0.1", port: 1234, nonstop: true)
p [collector.chosen.class, collector.chosen.instance_variable_get(:@port)]
d.open_unix(sock_dir: ".", sock_path: "fixture", nonstop: true)
p [collector.chosen.class, collector.chosen.instance_variable_get(:@sock_path)]
d.open_tcp(host: "127.0.0.1", port: 9222, nonstop: true)
p collector.chosen.instance_variable_get(:@port)
# The interceptor consumes this request before it reaches Signal.
s = d::Session.allocate
s.instance_variable_set(:@q_evt, Queue.new)
s.intercept_trap_sigint_start(:local)
d.send(:remove_const, :SESSION)
d.const_set(:SESSION, s)
observer = Object.new.extend(d::TrapInterceptor)
p [observer.trap(:INT, "fixture"), s.intercept_trap_sigint_end]
