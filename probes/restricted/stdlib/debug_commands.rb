# targets: DEBUGGER__.load_rc DEBUGGER__.setup_initial_suspend DEBUGGER__::Session#active? DEBUGGER__::Session#add_preset_commands DEBUGGER__::Session#after_fork_parent DEBUGGER__::Session#ask DEBUGGER__::Session#before_fork DEBUGGER__::Session#cancel_auto_continue DEBUGGER__::Session#capture_exception_frames DEBUGGER__::Session#check_postmortem DEBUGGER__::Session#check_unsafe DEBUGGER__::Session#config_command DEBUGGER__::Session#config_set DEBUGGER__::Session#config_show DEBUGGER__::Session#enter_postmortem_session DEBUGGER__::Session#extend_feature DEBUGGER__::Session#get_thread_client DEBUGGER__::Session#in_subsession? DEBUGGER__::Session#inspect DEBUGGER__::Session#intercept_trap_sigint DEBUGGER__::Session#intercept_trap_sigint? DEBUGGER__::Session#intercept_trap_sigint_end DEBUGGER__::Session#intercept_trap_sigint_start DEBUGGER__::Session#intercepted_sigint_cmd DEBUGGER__::Session#managed_thread_clients DEBUGGER__::Session#on_load DEBUGGER__::Session#on_thread_begin DEBUGGER__::Session#pop_event DEBUGGER__::Session#postmortem= DEBUGGER__::Session#process_command DEBUGGER__::Session#process_event DEBUGGER__::Session#process_group DEBUGGER__::Session#process_info DEBUGGER__::Session#prompt DEBUGGER__::Session#register_default_command DEBUGGER__::Session#remote? DEBUGGER__::Session#repl_add_breakpoint DEBUGGER__::Session#repl_add_watch_breakpoint DEBUGGER__::Session#request_eval DEBUGGER__::Session#request_tc DEBUGGER__::Session#request_tc_with_restarted_threads DEBUGGER__::Session#save_int_trap DEBUGGER__::Session#set_no_sigint_hook DEBUGGER__::Session#setup_threads DEBUGGER__::Session#show_help DEBUGGER__::Session#step_command DEBUGGER__::Session#stop_stepping? DEBUGGER__::Session#subsession_id DEBUGGER__::Session#switch_thread DEBUGGER__::Session#thread_list DEBUGGER__::Session#update_thread_list DEBUGGER__::Session#wait_command DEBUGGER__::ThreadClient#on_breakpoint DEBUGGER__::ThreadClient#on_init DEBUGGER__::ThreadClient#on_load DEBUGGER__::ThreadClient#on_trace DEBUGGER__::ThreadClient#replay_suspend DEBUGGER__::ThreadClient#step_tp DEBUGGER__::ThreadClient#wait_next_action DEBUGGER__::ThreadClient#wait_next_action_ DEBUGGER__::ThreadClient#wait_reply DEBUGGER__::ThreadClient.current DEBUGGER__::UI_Base#event DEBUGGER__::UI_Base#flush DEBUGGER__::UI_Base#ignore_output_on_suspend?
require "debug/session"
raise "debugger already started" if defined?(DEBUGGER__::SESSION)
class CommandOutput < DEBUGGER__::UI_Base
  def initialize
    @lines = []
  end

  attr_reader :lines

  def puts(text = "")
    @lines << text
  end

  def ask(question)
    @lines << question
    "y"
  end

  def width
    80
  end

  def remote?
    false
  end

  def activate_sigint
    @lines << :enabled
  end

  def deactivate_sigint
    @lines << :disabled
  end

  def after_fork_parent
    @lines << :parent
  end
end

d = DEBUGGER__
ui = CommandOutput.new
q = Queue.new
inbox = Queue.new
s = d::Session.allocate
client = d::ThreadClient.new(3, q, inbox)
# Only a queue and local data, no debugger loop or server thread.
{ui: ui, q_evt: q, commands: {}, tc: client, th_clients: {Thread.current => client},
 process_group: d::ProcessGroup.new, subsession_stack: [], subsession_id: 2,
 sr: d::SourceRepository.new, bps: {}, tracers: {}, intercept_trap_sigint: false,
 thread_stopper: TracePoint.new(:line) {}, session_server: Thread.current, tc_id: 3}.each do |name, value|
  s.instance_variable_set(:"@#{name}", value)
end
d.const_set(:SESSION, s)
p [s.inspect, s.active?, s.remote?, s.width, s.prompt, s.process_info, s.process_group.multi?,
   s.in_subsession?, s.subsession_id, s.stop_stepping?("sample.rb", 7, 1)]
s.extend_feature(ui: Module.new { def extra; :added; end })
p [ui.extra, ui.ignore_output_on_suspend?, ui.flush]
ui.event(:suspend_trap, :sample)
s.before_fork(false)
s.after_fork_parent
s.set_no_sigint_hook(false, true)
s.set_no_sigint_hook(true, false)
s.intercept_trap_sigint_start("DEFAULT")
p [s.save_int_trap("IGNORE"), s.intercepted_sigint_cmd,
   s.intercept_trap_sigint(false) { s.intercept_trap_sigint? },
   s.intercept_trap_sigint?, s.intercept_trap_sigint_end]
p [s.ask("continue?"), ui.lines]
ui.lines.clear

s.register_default_command
s.add_preset_commands("fixture", ["# comment\nhelp step", "config show_frames"], kick: false)
s.cancel_auto_continue
p [s.wait_command, s.wait_command, s.wait_command, s.process_command("")]
s.check_postmortem
s.check_unsafe
s.config_command("set show_frames 3")
s.config_show(:unknown)
p [ui.lines.join.include?("step"), ui.lines.join.include?("show_frames"), ui.lines.last]
s.postmortem = false
ex = s.capture_exception_frames { raise ArgumentError, "sample" }
p [ex.class, ex.instance_variable_get(:@__debugger_postmortem_frames).any?]

s.step_command(:in, "back 2")
s.repl_add_breakpoint("Example#method")
s.repl_add_watch_breakpoint("@value")
s.request_eval(:p, "42")
p Array.new(4) { inbox.pop(true) }

s.setup_threads
s.on_thread_begin(Thread.current)
client.set_mode(:waiting)
s.switch_thread(0)
p [s.managed_thread_clients.include?(client), s.get_thread_client == client, d::ThreadClient.current == client]
client.set_mode(:running)
seq = RubyVM::InstructionSequence.of(ui.method(:width))
client.event!(:load, seq, nil)
s.process_event(s.pop_event)
p inbox.pop(true)
[:on_init, :on_load, :on_trace].each do |name|
  client << [:continue]
  case name
  when :on_init then client.on_init("fixture")
  when :on_load then client.on_load(seq, nil)
  when :on_trace then client.on_trace(1, "sample")
  end
  p [s.pop_event[2], client.running?]
end
recorder = d::ThreadClient::Recorder.new
recorder.backup_frames = []
client.instance_variable_set(:@recorder, recorder)
client << [:continue]
client.replay_suspend
p [s.pop_event[2], client.running?]
client << [:continue]
s.enter_postmortem_session(ex)
p [s.pop_event[2], client.running?]
client.step_tp(1, [:raise]) { false }
client.deactivate
s.config_set("show_frames", "4")
s.show_help("step")
s.thread_list
p [s.update_thread_list.first.include?(client), s.resolve_path(__FILE__) == File.realpath(__FILE__)]
s.on_load(seq, nil)
s.request_tc([:continue])
client.set_mode(:waiting)
client.wait_next_action
s.request_tc_with_restarted_threads([:continue])
client.set_mode(:waiting)
client.wait_next_action_
client << [:continue]
client.wait_reply([:init, "local"])
p [s.pop_event[2], client.running?]
client.mark_as_management
client.on_breakpoint(Struct.new(:event).new(:line), nil)
d::CONFIG[:nonstop] = true
d.setup_initial_suspend
d::CONFIG[:no_rc] = true
d::CONFIG[:commands] = "help;;config show_frames"
d.load_rc
p s.instance_variable_get(:@preset_command).commands
q.close
p s.active?
