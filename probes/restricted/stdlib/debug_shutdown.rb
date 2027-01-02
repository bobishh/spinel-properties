# targets: DEBUGGER__::Session#deactivate DEBUGGER__::Session#reset_ui DEBUGGER__::Session#session_server_main DEBUGGER__::Session#wait_command_loop
require "debug/session"
require "stringio"
raise "debugger already started" if defined?(DEBUGGER__::SESSION)
class InertUI < StringIO
  def activate(session)
    puts "activated"
  end
  def deactivate
    puts "deactivated"
  end
end
d = DEBUGGER__
s = d::Session.allocate
inbox = Queue.new
ui = InertUI.new
q = Queue.new
client = d::ThreadClient.new(1, q, inbox)
{ui: ui, q_evt: q, tc: client, th_clients: {Thread.current => client},
 commands: {}, bps: {}, tracers: {}, thread_stopper: TracePoint.new(:raise) {},
 tp_load_script: TracePoint.new(:script_compiled) {}, tp_thread_begin: TracePoint.new(:thread_begin) {},
 tp_thread_end: TracePoint.new(:thread_end) {}}.each do |name, value|
  s.instance_variable_set(:"@#{name}", value)
end
d.const_set(:SESSION, s)
s.register_default_command
s.add_preset_commands("local", ["break Example#sample"], kick: false)
s.wait_command_loop
p inbox.pop(true)
ui2 = InertUI.new
s.reset_ui(ui2)
p [ui.string.include?("deactivated"), ui2.string]
q.close
s.session_server_main
p [inbox.closed?, s.active?, ui2.string]
s.deactivate
p s.active?
