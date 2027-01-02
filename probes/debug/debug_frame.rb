# targets: DEBUGGER__::FrameInfo#_callee DEBUGGER__::FrameInfo#_callee= DEBUGGER__::FrameInfo#_local_variables DEBUGGER__::FrameInfo#_local_variables= DEBUGGER__::FrameInfo#binding DEBUGGER__::FrameInfo#binding= DEBUGGER__::FrameInfo#block_identifier DEBUGGER__::FrameInfo#c_identifier DEBUGGER__::FrameInfo#callee DEBUGGER__::FrameInfo#class DEBUGGER__::FrameInfo#class= DEBUGGER__::FrameInfo#dupped_binding DEBUGGER__::FrameInfo#dupped_binding= DEBUGGER__::FrameInfo#eval_binding DEBUGGER__::FrameInfo#frame_depth DEBUGGER__::FrameInfo#frame_depth= DEBUGGER__::FrameInfo#frame_type DEBUGGER__::FrameInfo#has_raised_exception DEBUGGER__::FrameInfo#has_raised_exception= DEBUGGER__::FrameInfo#has_return_value DEBUGGER__::FrameInfo#has_return_value= DEBUGGER__::FrameInfo#iseq DEBUGGER__::FrameInfo#iseq= DEBUGGER__::FrameInfo#iseq_parameters_info DEBUGGER__::FrameInfo#local_variables DEBUGGER__::FrameInfo#location DEBUGGER__::FrameInfo#location= DEBUGGER__::FrameInfo#location_str DEBUGGER__::FrameInfo#matchable_location DEBUGGER__::FrameInfo#method_identifier DEBUGGER__::FrameInfo#name DEBUGGER__::FrameInfo#other_identifier DEBUGGER__::FrameInfo#parameters_info DEBUGGER__::FrameInfo#path DEBUGGER__::FrameInfo#pretty_path DEBUGGER__::FrameInfo#raised_exception DEBUGGER__::FrameInfo#raised_exception= DEBUGGER__::FrameInfo#realpath DEBUGGER__::FrameInfo#return_str DEBUGGER__::FrameInfo#return_value DEBUGGER__::FrameInfo#return_value= DEBUGGER__::FrameInfo#self DEBUGGER__::FrameInfo#self= DEBUGGER__::FrameInfo#show_line DEBUGGER__::FrameInfo#show_line= DEBUGGER__::FrameInfo.[] DEBUGGER__::FrameInfo.inspect DEBUGGER__::FrameInfo.keyword_init? DEBUGGER__::FrameInfo.members DEBUGGER__::FrameInfo.new DEBUGGER__::FrameInfo.pretty_path
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "pp"
ENV.delete_if { |name, _| name.start_with?("RUBY_DEBUG_") }
ENV["NO_COLOR"] = "1"
require "debug/config"
raise "unexpected session" if defined?(DEBUGGER__::SESSION)
require "debug/frame_info"
k = DEBUGGER__::FrameInfo
f = k.new
p [k.inspect, k.keyword_init?, k.members, k[:sample].location]
place = Struct.new(:path, :absolute_path, :lineno, :label, :base_label)
unit = Struct.new(:type, :parameters_symbols)
f.location = place.new("demo.rb", "local/demo.rb", 7, "block in x", "x")
f.self = "demo"
f.class = String
f.binding = nil
f.iseq = nil
f.frame_depth = 2
f.has_return_value = false
f.return_value = 3
f.has_raised_exception = true
f.raised_exception = ArgumentError.new("x")
f.show_line = 7
p [f.location.path, f.self, f.class, f.binding, f.iseq, f.frame_depth, f.show_line]
p [f.has_return_value, f.return_value, f.return_str, f.has_raised_exception, f.raised_exception.message]
p [f.path, f.realpath, f.location_str, f.pretty_path, f.matchable_location, k.pretty_path(nil)]
p [f.frame_type, f.c_identifier, f.name, f.iseq_parameters_info]
f._local_variables = {x: 1}
f._callee = :x
f.iseq = unit.new(:block, [])
p [f._local_variables, f.local_variables, f._callee, f.callee, f.frame_type, f.block_identifier, f.name]
f.iseq = unit.new(:method, [])
p [f.method_identifier, f.name, f.parameters_info, f.iseq_parameters_info]
f._callee = nil
p [f.other_identifier, f.name]
f.dupped_binding = binding
p f.eval_binding.equal?(f.dupped_binding)
p defined?(DEBUGGER__::SESSION)
