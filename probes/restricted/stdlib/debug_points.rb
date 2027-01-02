# targets: DEBUGGER__.add_catch_breakpoint DEBUGGER__.add_line_breakpoint DEBUGGER__::Breakpoint#delete DEBUGGER__::Breakpoint#deleted? DEBUGGER__::Breakpoint#description DEBUGGER__::Breakpoint#disable DEBUGGER__::Breakpoint#duplicable? DEBUGGER__::Breakpoint#enable DEBUGGER__::Breakpoint#enabled? DEBUGGER__::Breakpoint#generate_label DEBUGGER__::Breakpoint#key DEBUGGER__::Breakpoint#oneshot? DEBUGGER__::Breakpoint#safe_eval DEBUGGER__::Breakpoint#setup DEBUGGER__::Breakpoint#skip_path? DEBUGGER__::Breakpoint#skip_src DEBUGGER__::Breakpoint#suspend DEBUGGER__::Breakpoint#to_s DEBUGGER__::CatchBreakpoint#description DEBUGGER__::CatchBreakpoint#last_exc DEBUGGER__::CatchBreakpoint#setup DEBUGGER__::CatchBreakpoint#to_s DEBUGGER__::CheckBreakpoint#setup DEBUGGER__::CheckBreakpoint#to_s DEBUGGER__::ISeqBreakpoint#enable DEBUGGER__::ISeqBreakpoint#setup DEBUGGER__::LineBreakpoint#activate DEBUGGER__::LineBreakpoint#activate_exact DEBUGGER__::LineBreakpoint#command DEBUGGER__::LineBreakpoint#cond DEBUGGER__::LineBreakpoint#duplicable? DEBUGGER__::LineBreakpoint#enable DEBUGGER__::LineBreakpoint#hook_call DEBUGGER__::LineBreakpoint#inspect DEBUGGER__::LineBreakpoint#iseq DEBUGGER__::LineBreakpoint#iterate_iseq DEBUGGER__::LineBreakpoint#line DEBUGGER__::LineBreakpoint#oneshot DEBUGGER__::LineBreakpoint#path DEBUGGER__::LineBreakpoint#path_is? DEBUGGER__::LineBreakpoint#setup DEBUGGER__::LineBreakpoint#to_s DEBUGGER__::LineBreakpoint#try_activate DEBUGGER__::LineBreakpoint.copy DEBUGGER__::MethodBreakpoint#enable DEBUGGER__::MethodBreakpoint#eval_class_name DEBUGGER__::MethodBreakpoint#klass DEBUGGER__::MethodBreakpoint#method DEBUGGER__::MethodBreakpoint#override DEBUGGER__::MethodBreakpoint#search_method DEBUGGER__::MethodBreakpoint#setup DEBUGGER__::MethodBreakpoint#sig DEBUGGER__::MethodBreakpoint#sig_method_name DEBUGGER__::MethodBreakpoint#to_s DEBUGGER__::MethodBreakpoint#try_enable DEBUGGER__::Session#add_bp DEBUGGER__::Session#add_catch_breakpoint DEBUGGER__::Session#add_check_breakpoint DEBUGGER__::Session#add_iseq_breakpoint DEBUGGER__::Session#add_line_breakpoint DEBUGGER__::Session#bp_index DEBUGGER__::Session#clean_bps DEBUGGER__::Session#clear_all_breakpoints DEBUGGER__::Session#clear_breakpoints DEBUGGER__::Session#clear_catch_breakpoints DEBUGGER__::Session#clear_line_breakpoints DEBUGGER__::Session#delete_bp DEBUGGER__::Session#iterate_bps DEBUGGER__::Session#method_added DEBUGGER__::Session#rehash_bps DEBUGGER__::Session#repl_add_catch_breakpoint DEBUGGER__::Session#resolve_path DEBUGGER__::Session#show_bps DEBUGGER__::Session.activate_method_added_trackers DEBUGGER__::Session.deactivate_method_added_trackers DEBUGGER__::ThreadClient#frame_eval DEBUGGER__::ThreadClient#frame_eval_core DEBUGGER__::ThreadClient#make_breakpoint DEBUGGER__::ThreadClient#show_outline DEBUGGER__::WatchIVarBreakpoint#setup DEBUGGER__::WatchIVarBreakpoint#to_s DEBUGGER__::WatchIVarBreakpoint#watch_eval
require "debug/session"
require "stringio"
raise "debugger already started" if defined?(DEBUGGER__::SESSION)

class PointFixture
  def sample
    :ok
  end
end

# Resolve one fixture name without evaluating code.
class FixtureLookup
  def eval(name, *)
    {"PointFixture" => PointFixture}.fetch(name)
  end

  def source_location
    ["sample.rb", 2]
  end
end

d = DEBUGGER__
session = d::Session.allocate
d.const_set(:SESSION, session)
output = StringIO.new
session.instance_variable_set(:@ui, output)
session.instance_variable_set(:@bps, {})
session.instance_variable_set(:@subsession_stack, [:fixture])
client = d::ThreadClient.new(1, Queue.new, Queue.new)
client.mark_as_management
Thread.current.debug_thread_client = client
d.skip_all

begin
  base = d::Breakpoint.allocate
  p base.to_s
  base.setup
rescue RuntimeError => e
  p [e.class, e.message]
end
seq = RubyVM::InstructionSequence.of(PointFixture.instance_method(:sample))
bp = d.add_line_breakpoint(__FILE__, seq.first_lineno, oneshot: true, skip_activate: true)
p [bp.path_is?(File.realpath(__FILE__)), bp.line, bp.cond, bp.command, bp.iseq, bp.hook_call,
   bp.oneshot, bp.oneshot?, bp.skip_src, bp.duplicable?, bp.inspect.include?("pending")]
copy = d::LineBreakpoint.copy(bp, seq)
p [copy.iseq == seq, copy.enabled?, copy.description.include?("oneshot")]
copy.delete
p [copy.enabled?, copy.deleted?, session.bp_index(bp.key).last]
session.show_bps
session.clear_line_breakpoints(__FILE__)
p [bp.deleted?, session.bp_index(bp.key)]
catcher = d.add_catch_breakpoint("FixtureMissing")
p [catcher.enabled?, catcher.duplicable?, catcher.last_exc, catcher.description, catcher.to_s]
session.clear_catch_breakpoints("FixtureMissing")
another = session.repl_add_catch_breakpoint("AnotherFixture path: sample")
p [another.skip_path?("sample.rb"), another.skip_path?("other.rb")]
session.delete_bp(0)
check = session.add_check_breakpoint("sample", nil, nil)
check.disable
p [check.to_s, check.safe_eval(FixtureLookup.new, "PointFixture")]
check.delete
session.clean_bps
target = session.add_iseq_breakpoint(seq)
p target.enabled?
session.clear_all_breakpoints
p [target.deleted?, output.string.include?("pending")]

record = Struct.new(:eval_binding, :has_return_value, :has_raised_exception).new(FixtureLookup.new)
client.instance_variable_set(:@target_frames, [record])
p client.frame_eval("PointFixture")
p client.frame_eval_core("PointFixture", FixtureLookup.new)
method = client.make_breakpoint([:method, "PointFixture", "#", "sample"])
method.disable
p [method.sig, method.sig_method_name, method.klass, method.method.owner, method.to_s.include?("sample")]
method.override(Class.new(PointFixture))
watch = client.make_breakpoint([:watch, :@item, PointFixture, nil])
watch.disable
p [watch.to_s, watch.watch_eval(nil), watch.enabled?]

d::Session.activate_method_added_trackers
d::Session.deactivate_method_added_trackers
def sample_binding(name)
  binding
end
session.method_added(Struct.new(:binding).new(sample_binding(:sample)))
session.instance_variable_set(:@ui, Struct.new(:width).new(80))
def record.local_variables
  {amount: 42}
end
client.show_outline("PointFixture")
p client.instance_variable_get(:@output).join.include?("amount")
# Management clients ignore breakpoint suspensions.
target.instance_variable_set(:@tp, Struct.new(:event).new(:line))
p [client.management?, target.suspend]
p [bp.path == File.realpath(__FILE__), bp.to_s.include?("pending"), bp.generate_label("sample").include?("sample")]
bp.setup
bp.enable
locations = []
bp.iterate_iseq(seq) { |entry| locations << entry.first_lineno }
p locations
session.rehash_bps
p session.add_bp(bp) == bp
session.iterate_bps { |key, point, index| p [index, point.deleted?] }
session.clear_breakpoints { true }
p session.add_line_breakpoint(__FILE__, 2, skip_activate: true).line
session.add_catch_breakpoint("UnknownFixture").disable
session.clear_all_breakpoints
catcher.setup
catcher.enable
catcher.disable
check.setup
watch.setup
target.setup
target.enable
target.disable
method.setup
p [method.eval_class_name, method.search_method.name]
method.try_enable
method.disable
method.enable
method.disable
candidate = d::LineBreakpoint.new(__FILE__, seq.first_lineno, skip_activate: true, oneshot: true)
candidate.try_activate(seq)
candidate.disable
candidate.activate_exact(seq, [:RUBY_EVENT_CALL], seq.first_lineno)
candidate.disable
candidate.activate(seq, :call, seq.first_lineno)
candidate.disable
p [candidate.line, candidate.enabled?, candidate.iseq == seq]
p session.resolve_path(__FILE__) == File.realpath(__FILE__)
