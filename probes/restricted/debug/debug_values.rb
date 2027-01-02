# targets: DEBUGGER__::UI_DAP.local_to_remote_path DEBUGGER__::UI_DAP.local_fs_map_set DEBUGGER__::UI_DAP.remote_to_local_path DEBUGGER__::UI_DAP#ignore_output_on_suspend? DEBUGGER__::NaiveString#str DEBUGGER__::ThreadClient#type_name DEBUGGER__::ThreadClient#value_inspect DEBUGGER__::ThreadClient#variable_ DEBUGGER__::Session#register_var DEBUGGER__::Session#register_vars DEBUGGER__::Session#find_waiting_tc DEBUGGER__::UI_DAP#respond DEBUGGER__::UI_DAP#send_response DEBUGGER__::UI_DAP#send_event DEBUGGER__::UI_DAP#event DEBUGGER__::UI_DAP#puts
require "rubygems"
# Supply only the primitive value formatting dependencies of the data adapter.
module DEBUGGER__
  module GlobalVariablesHelper
  end
  M_CLASS = Object.instance_method(:class)
  M_NAME = Module.instance_method(:name)
  M_INSTANCE_VARIABLES = Object.instance_method(:instance_variables)
  def self.safe_inspect(obj, short:, max_length:)
    obj.inspect[0, max_length]
  end
end
require "debug/server_dap"
paths = DEBUGGER__::UI_DAP
p paths.local_to_remote_path("/work/items.rb")
p paths.local_fs_map_set("/demo:/work/,/old/:/archive")
p paths.remote_to_local_path("/demo/items.rb")
p paths.local_to_remote_path("/archive/data.txt")
p paths.remote_to_local_path("/demonstration/items.rb")
p paths.local_to_remote_path("/elsewhere")
p Object.new.extend(paths).ignore_output_on_suspend?
names = DEBUGGER__::NaiveString.new("example\nline")
p names.str
client = DEBUGGER__::ThreadClient.allocate
client.instance_variable_set(:@var_map, {})
p client.type_name([1, 2])
p client.value_inspect("x" * 210).length # outcome=test_double
p client.variable_("two", [1, 2], indexedVariables: 2) # outcome=test_double
p client.variable_("text", names, namedVariables: 2) # outcome=test_double
helper = DEBUGGER__::Session.allocate
lookup = {}
helper.instance_variable_set(:@var_map, lookup)
first = {variablesReference: 7}
helper.register_var(first, 3) # outcome=test_double
items = [{variablesReference: 0}, {variablesReference: 15}]
helper.register_vars(items, 7) # outcome=test_double
p [first, items, lookup]
begin
  helper.register_vars(items, :invalid) # outcome=RuntimeError
  raise "missing key validation"
rescue RuntimeError => err
  raise unless err.message == ":invalid"
  p [err.class, err.message]
end
Entry = Struct.new(:id, :waiting?)
helper.instance_variable_set(:@th_clients, {one: Entry.new(1, false), two: Entry.new(2, true)})
[1, 2, 3].each do |id|
  p helper.find_waiting_tc(id)&.id # outcome=test_double
end
# Record ordinary output arguments without a transport.
class Notes
  include DEBUGGER__::UI_DAP
  attr_reader :records
  def initialize
    @records = []
  end
  def send(**values)
    @records << values
  end
end
notes = Notes.new
note = {"command"=>"sample", "seq"=>5}
notes.respond(note, {success: true, count: 3}) # outcome=test_double
notes.send_response(note, success: false, message: "missing") # outcome=test_double
notes.send_event("sample", total: 2) # outcome=test_double
notes.event(:load, "fixture.rb", true) # outcome=test_double
notes.puts("demo\n") # outcome=test_double
p notes.records
