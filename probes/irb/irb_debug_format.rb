# targets: IRB::Command::Backtrace#execute IRB::Command::Break#execute IRB::Command::Catch#execute IRB::Command::Continue#execute IRB::Command::Debug#execute IRB::Command::Debug#execute_debug_command IRB::Command::DebugCommand.category IRB::Command::DebugCommand.description IRB::Command::Delete#execute IRB::Command::Finish#execute IRB::Command::Info#execute IRB::Command::Next#execute IRB::Command::Step#execute
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "irb"
require "irb/command/debug"
m = IRB::Command
fake = Struct.new(:with_debugger).new(true)
p [m::DebugCommand.category, m::DebugCommand.description]
dbg = m::Debug.new(fake)
p dbg.execute("")
p catch(:IRB_EXIT) { dbg.execute_debug_command(pre_cmds: "sample ") }
[m::Backtrace, m::Break, m::Catch, m::Continue, m::Delete, m::Finish, m::Info, m::Next, m::Step].each do |klass|
  p [klass, catch(:IRB_EXIT) { klass.new(fake).execute("2 ") }]
end
