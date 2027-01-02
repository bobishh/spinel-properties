# targets: DEBUGGER__::DAP_TraceInspector::Custom_Recorder#dropped_trace_cnt= DEBUGGER__::DAP_TraceInspector::Custom_Recorder#append DEBUGGER__::DAP_TraceInspector::Custom_Recorder#dropped_trace_cnt DEBUGGER__::DAP_TraceInspector::MultiTracer#dropped_trace_cnt= DEBUGGER__::DAP_TraceInspector::MultiTracer#call_identifier_str DEBUGGER__::DAP_TraceInspector::MultiTracer#parameters_info DEBUGGER__::DAP_TraceInspector::MultiTracer#call_trace_log DEBUGGER__::DAP_TraceInspector::MultiTracer#append DEBUGGER__::DAP_TraceInspector::MultiTracer#line_trace_log DEBUGGER__::DAP_TraceInspector::MultiTracer#dropped_trace_cnt DEBUGGER__::DAP_TraceInspector::MultiTracer#log DEBUGGER__::DAP_TraceInspector::MultiTracer#skip? DEBUGGER__::DAP_TraceInspector::MultiTracer#skip_with_pattern? DEBUGGER__::DAP_TraceInspector::Custom_Session#find_multi_trace DEBUGGER__::DAP_TraceInspector::Custom_Session#process_trace_cmd DEBUGGER__::DAP_TraceInspector::Custom_Session#custom_dap_request_rdbgTraceInspector DEBUGGER__::DAP_TraceInspector::Custom_Session#process_event_record_cmd DEBUGGER__::DAP_TraceInspector::Custom_Session#custom_dap_request_event_rdbgTraceInspector DEBUGGER__::DAP_TraceInspector::Custom_Session#process_record_cmd DEBUGGER__::DAP_TraceInspector::Custom_ThreadClient#process_record_cmd DEBUGGER__::DAP_TraceInspector::Custom_ThreadClient#custom_dap_request_rdbgTraceInspector DEBUGGER__::DAP_TraceInspector::Custom_UI_DAP#custom_dap_request_rdbgTraceInspector
require "rubygems"
module DEBUGGER__
  module SkipPathHelper
    def skip_path?(path) = path == "ignore.rb"
  end
  module Color
  end
  class ThreadClient
    class Recorder
      attr_reader :log
      def initialize
        @log = []
      end
    end
    def self.current = self
    def self.management? = false
  end
  class Registry
    attr_reader :features
    def extend_feature(**features)
      @features = features
    end
  end
  SESSION = Registry.new
  def self.safe_inspect(value, **options) = value.inspect
  def self.frame_depth = 4
end
require "debug/tracer"
require "debug/dap_custom/traceInspector"
records = DEBUGGER__::DAP_TraceInspector::Custom_Recorder.new(max_log_size: 2)
records.dropped_trace_cnt = 3 # outcome=test_double
%w[a b c].each do |frame|
  records.append([frame]) # outcome=test_double
end
p [records.dropped_trace_cnt, records.log] # outcome=test_double
# Bypass the parent constructor, which would turn on a runtime trace.
history = DEBUGGER__::DAP_TraceInspector::MultiTracer.allocate
history.instance_variable_set(:@max_log_size, 2)
history.instance_variable_set(:@log, [])
history.instance_variable_set(:@pattern, /items/)
history.instance_variable_set(:@evts, [:call, :line])
history.dropped_trace_cnt = 1 # outcome=test_double
Event = Struct.new(:path, :lineno, :event, :defined_class, :method_id, :parameters, :binding)
class Inputs
  def local_variable_get(name)
    {sample: 3}.fetch(name) { raise NameError, "absent" }
  end
end
point = Event.new("items.rb", 2, :call, Array, :size, [[:req, :sample], [:opt, :absent]], Inputs.new)
p history.call_identifier_str(point) # outcome=test_double
args = history.parameters_info(point) # outcome=test_double
call = history.call_trace_log(point, params: args, return_str: "3") # outcome=test_double
p call
history.append(call) # outcome=test_double
point.event = :line
[5, 7].each do |line|
  point.lineno = line
  row = history.line_trace_log(point) # outcome=test_double
  history.append(row) # outcome=test_double
end
p [history.dropped_trace_cnt, history.log] # outcome=test_double
%w[items.rb other.rb ignore.rb].each do |file|
  point.path = file
  p [file, history.skip?(point), history.skip_with_pattern?(point)] # outcome=test_double
end
registry = Object.new.extend(DEBUGGER__::SESSION.features[:session])
Entry = Struct.new(:type)
lookup = {1 => Entry.new("line")}
registry.instance_variable_set(:@tracers, lookup)
p registry.find_multi_trace # outcome=test_double
lookup[2] = Entry.new("multi")
p registry.find_multi_trace.type # outcome=test_double
# All collect operations below read prepopulated records into arrays.
class Display
  attr_reader :rows
  def initialize
    @rows = []
  end
  def puts(text)
    @rows << text
  end
  def respond(request, values)
    @rows << [request, values]
  end
end
display = Display.new
registry.instance_variable_set(:@ui, display)
stat = Struct.new(:type, :log, :dropped_trace_cnt)
lookup[2] = stat.new("multi", ["first", "last"], 3)
sample = {"arguments"=>{"command"=>"trace", "subCommand"=>"collect"}}
p registry.process_trace_cmd(sample) # outcome=test_double
p registry.custom_dap_request_rdbgTraceInspector(sample) # outcome=test_double
record = {"arguments"=>{"command"=>"record", "subCommand"=>"collect", "threadId"=>7}}
registry.process_event_record_cmd(record, {logs: ["a"], dropped_trace_cnt: 1}) # outcome=test_double
registry.custom_dap_request_event_rdbgTraceInspector(record, {logs: ["b"], dropped_trace_cnt: 0}) # outcome=test_double
p display.rows
def registry.find_waiting_tc(id)
  @matches.fetch(id)
end
matches = {7=>[]}
registry.instance_variable_set(:@matches, matches)
registry.process_record_cmd(record) # outcome=test_double
p matches
location = Struct.new(:path, :lineno).new("fixture.rb", 3)
entry = Struct.new(:name, :location, :frame_depth, :iseq_parameters_info, :return_str)
data = entry.new("size", location, 2, [{name: :input, value: "1"}], "2")
cache = Struct.new(:log, :log_index, :dropped_trace_cnt).new([[data]], 1, 2)
reader = Object.new.extend(DEBUGGER__::SESSION.features[:thread_client])
reader.instance_variable_set(:@recorder, cache)
def reader.event!(*values)
  p values.last
end
reader.process_record_cmd(record) # outcome=test_double
reader.custom_dap_request_rdbgTraceInspector(record) # outcome=test_double
queue = []
visitor = Object.new.extend(DEBUGGER__::SESSION.features[:ui])
visitor.instance_variable_set(:@q_msg, queue)
visitor.custom_dap_request_rdbgTraceInspector(record) # outcome=test_double
p queue
