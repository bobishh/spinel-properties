# targets: DEBUGGER__::MultiProcessGroup#after_fork DEBUGGER__::MultiProcessGroup#info DEBUGGER__::MultiProcessGroup#lock DEBUGGER__::MultiProcessGroup#locked? DEBUGGER__::MultiProcessGroup#multi_process! DEBUGGER__::MultiProcessGroup#sync DEBUGGER__::MultiProcessGroup#unlock DEBUGGER__::ProcessGroup#after_fork DEBUGGER__::ProcessGroup#lock DEBUGGER__::ProcessGroup#locked? DEBUGGER__::ProcessGroup#multi? DEBUGGER__::ProcessGroup#multi_process! DEBUGGER__::ProcessGroup#sync DEBUGGER__::ProcessGroup#trylock DEBUGGER__::ProcessGroup#unlock
require "debug/session"
raise "debugger already started" if defined?(DEBUGGER__::SESSION)
group = DEBUGGER__::ProcessGroup.new
p [group.multi?, group.locked?, group.trylock, group.unlock, group.lock, group.sync { 5 }, group.after_fork]
group.multi_process!
begin
  group.multi_process!
  group.after_fork(child: false)
  group.info("local")
  group.lock
  p group.locked?
  group.unlock
  p [group.locked?, group.sync { [group.locked?, group.sync { :inner }] }, group.locked?]
ensure
  group.instance_variable_get(:@lock_file)&.close
  group.instance_variable_get(:@lock_tempfile).unlink
end
