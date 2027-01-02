# targets: DEBUGGER__::Session#activate_irb_integration DEBUGGER__::ThreadClient#show_by_editor DEBUGGER__::ThreadClient#show_globals
require "debug/session"
require "tmpdir"
raise "debugger already started" if defined?(DEBUGGER__::SESSION)
d = DEBUGGER__
session = d::Session.allocate
session.instance_variable_set(:@ui, Struct.new(:width).new(72))
d.const_set(:SESSION, session)
class DisplayClient < DEBUGGER__::ThreadClient
  def safe_global_variables
    [:$fixture_item]
  end
  def activate_irb_integration
    :requested
  end
end
client = DisplayClient.new(1, Queue.new, Queue.new)
session.instance_variable_set(:@session_server, Thread.current)
session.instance_variable_set(:@th_clients, {Thread.current => client})
$fixture_item = 23
client.show_globals(/fixture/)
Dir.mktmpdir do |dir|
  client.show_by_editor(File.join(dir, "absent"))
end
lines = client.instance_variable_get(:@output)
p [lines.first.include?("fixture_item"), lines.first.include?("23"), lines.last.include?("absent")]
p session.activate_irb_integration
