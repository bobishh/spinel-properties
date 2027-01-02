# targets: DEBUGGER__::UI_CDP::WebSocketUtils::Frame#<< DEBUGGER__::UI_CDP::WebSocketUtils::Frame#char DEBUGGER__::UI_CDP::WebSocketUtils::Frame#uint16 DEBUGGER__::UI_CDP::WebSocketUtils::Frame#ulonglong DEBUGGER__::UI_CDP::WebSocketUtils::Frame#b DEBUGGER__::Session#get_type DEBUGGER__::ThreadClient#propertyDescriptor_ DEBUGGER__::ThreadClient#propertyDescriptor DEBUGGER__::ThreadClient#internalProperty DEBUGGER__::ThreadClient#variable DEBUGGER__::ThreadClient#evaluate_result DEBUGGER__::ThreadClient#preview_ DEBUGGER__::ThreadClient#preview DEBUGGER__::ThreadClient#exceptionDetails DEBUGGER__::ThreadClient#search_const DEBUGGER__::UI_CDP#respond DEBUGGER__::UI_CDP#send_response DEBUGGER__::UI_CDP#respond_fail DEBUGGER__::UI_CDP#send_fail_response DEBUGGER__::UI_CDP#fire_event DEBUGGER__::UI_CDP#send_event DEBUGGER__::Session#fail_response DEBUGGER__::UI_CDP#get_source_code
require "rubygems"
module DEBUGGER__
  module GlobalVariablesHelper
  end
  M_CLASS = Object.instance_method(:class)
  def self.safe_inspect(obj, short:)
    obj.inspect
  end
end
require "debug/server_cdp"
buffer = DEBUGGER__::UI_CDP::WebSocketUtils::Frame.new
buffer << ["abc", ["x", "z"]]
buffer.char(255)
buffer.uint16(258)
buffer.ulonglong(4294967299)
p buffer.b.bytes
shapes = DEBUGGER__::Session.allocate
[[1], {}, "sample", true, :key, 42, nil, ArgumentError.new].each { |item| p shapes.get_type(item) }
items = DEBUGGER__::ThreadClient.allocate
objects = {}
items.instance_variable_set(:@obj_map, objects)
def summarize(property, objects)
  v = property.fetch(:value)
  [property[:name], property.keys, v[:type], v[:description], v[:subtype], objects.fetch(v[:objectId])]
end
p summarize(items.propertyDescriptor_("key", "x", "string", description: "letter"), objects) # outcome=test_double
p summarize(items.propertyDescriptor("letters", ["d", "f"]), objects) # outcome=test_double
p summarize(items.internalProperty("size", 3), objects) # outcome=test_double
p items.evaluate_result(15).slice(:type, :description, :value) # outcome=test_double
p items.preview_({type: "object", description: "pairs"}, {"a"=>7, "c"=>false}, false) # outcome=test_double
p items.variable("rows", [[2], 3])[:value][:preview] # outcome=test_double
overflow = items.preview("many", (1..101).to_a) # outcome=test_double
p [overflow[:overflow], overflow[:properties].size, overflow[:properties].last]
p items.preview("none", nil) # outcome=test_double
details = items.exceptionDetails(ArgumentError.new("sample"), "invalid") # outcome=test_double
p [details[:text], details[:exception][:subtype], details[:stackTrace][:callFrames].size]
# Only answer the fixed nesting question with synthetic namespaces.
module Samples
  class ExampleItem
  end
end
class Namespaces
  def eval(question)
    raise unless question == "::Module.nesting"
    [Samples]
  end
end
p items.search_const(Namespaces.new, "ExampleItem") # outcome=test_double
p items.search_const(Namespaces.new, "NoSuchExampleItem") # outcome=test_double
# The adapter only writes argument hashes to a local list.
class Rows
  attr_reader :all
  def initialize
    @all = []
  end
  def send(**row)
    @all << row
  end
end
rows = Rows.new
sink = Object.new.extend(DEBUGGER__::UI_CDP)
sink.instance_variable_set(:@ws_server, rows)
item = {"id"=>3}
sink.respond(item, label: "a") # outcome=test_double
sink.send_response(item, label: "b") # outcome=test_double
sink.respond_fail(item, message: "none") # outcome=test_double
sink.send_fail_response(item, message: "missing") # outcome=test_double
sink.fire_event("sample", index: 5) # outcome=test_double
sink.send_event("other", index: 6) # outcome=test_double
shapes.instance_variable_set(:@ui, sink)
p shapes.fail_response(item, message: "empty") # outcome=test_double
p rows.all
sink.instance_variable_set(:@src_map, {"fixture.txt"=>"one\ntwo\n"})
p sink.get_source_code("fixture.txt").lines.map(&:chomp) # outcome=test_double
