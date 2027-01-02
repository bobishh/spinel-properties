# targets: DEBUGGER__.safe_inspect DEBUGGER__::LimitedPP#<< DEBUGGER__::LimitedPP#buf DEBUGGER__::LimitedPP.pp
require "debug/session"
raise "unexpected session" if defined?(DEBUGGER__::SESSION)

printer = DEBUGGER__::LimitedPP
text = printer.new(5)
text << "sky"
p text.buf
catch(text) { text << "blue" }
p text.buf
values = [:blue, :green, :red]
p [printer.pp(values), printer.pp(values, 8)]
p [DEBUGGER__.safe_inspect(values), DEBUGGER__.safe_inspect(values, short: true, max_length: 8)]
raise "unexpected session" if defined?(DEBUGGER__::SESSION)
