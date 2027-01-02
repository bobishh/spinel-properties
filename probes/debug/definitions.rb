# targets: Thread#debug_thread_client Thread#debug_thread_client= Module#method_added BasicObject#singleton_method_added
require "debug/session"
raise "expected inactive debugger" if defined?(DEBUGGER__::SESSION)
owner=Module.new
sample=Object.new
p [:callbacks, owner.method_added(:ordinary), sample.singleton_method_added(:ordinary)]
t=Thread.current
saved=t.debug_thread_client
begin
  t.debug_thread_client=:marker
  p [:setting,t.debug_thread_client]
ensure
  t.debug_thread_client=saved
end
p [:restored,t.debug_thread_client.equal?(saved)]
