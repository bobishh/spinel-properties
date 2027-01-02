# targets: ENV.pretty_print
require "pp"
ENV.clear
ENV["SIZE"] = "3"
ENV["COLOR"] = "amber"
out = +""
printer = PP.new(out)
printer.guard_inspect_key { ENV.pretty_print(printer) }
printer.flush
p out
