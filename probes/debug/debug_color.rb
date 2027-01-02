# targets: DEBUGGER__::Color#color_pp DEBUGGER__::Color#colored_inspect DEBUGGER__::Color#colorize DEBUGGER__::Color#colorize_blue DEBUGGER__::Color#colorize_code DEBUGGER__::Color#colorize_cyan DEBUGGER__::Color#colorize_dim DEBUGGER__::Color#colorize_magenta DEBUGGER__::Color#irb_colorize DEBUGGER__::Color#with_inspection_error_guard
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "pp"
ENV.delete_if { |name, _| name.start_with?("RUBY_DEBUG_") }
ENV["NO_COLOR"] = "1"
require "debug/config"
raise "unexpected session" if defined?(DEBUGGER__::SESSION)
require "debug/color"
o = Object.new.extend(DEBUGGER__::Color)
p [o.colorize_cyan("x"), o.colorize_magenta("y"), o.colorize_blue("z"), o.colorize_dim("w")]
p [o.irb_colorize("x", [:BOLD]), o.colorize("x", [:BOLD])]
p o.colorize_code("x = 2").include?("x")
p [o.color_pp([1, :a], 40), o.colored_inspect({a: 1}, width: 20, no_color: true)]
p o.with_inspection_error_guard { raise ArgumentError, "demo" }
