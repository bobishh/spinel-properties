# targets: IRB::Inspector#init IRB::Inspector#inspect_value IRB::Inspector#support_stream_output? IRB::Inspector.def_inspector IRB::Inspector.keys_with_inspector
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "irb"
fmt = IRB.Inspector(proc { |x| "v=" + x.to_s }, proc { p :ready })
IRB::Inspector.def_inspector(:demo, fmt)
fmt.init
out = +""
fmt.inspect_value(42, out, colorize: false)
p [fmt.support_stream_output?, out, IRB::Inspector.keys_with_inspector(fmt)]
