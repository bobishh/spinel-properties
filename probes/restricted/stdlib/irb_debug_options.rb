# targets: IRB::Debug.insert_debug_break IRB::Debug.setup
require "irb"
require "irb/debug"
require "debug/session"
raise "debugger already started" if defined?(DEBUGGER__::SESSION)
class PointCollector
  def add_line_breakpoint(file, line, **options)
    p [File.basename(file), line.positive?, options]
  end
end
DEBUGGER__.const_set(:SESSION, PointCollector.new)
fixture = Struct.new(:context).new(Struct.new(:with_debugger, :io).new(true, nil))
p IRB::Debug.setup(fixture)
IRB::Debug.insert_debug_break(pre_cmds: "info")
