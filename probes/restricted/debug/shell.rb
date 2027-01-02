# targets: DEBUGGER__::Client.setup_autoload DEBUGGER__::Client.working_shell_type
require "debug/client"
require "stringio"
client=DEBUGGER__::Client
client.define_singleton_method(:`) { |command| "fixture" }
p client.working_shell_type
saved=$stdout
begin
  $stdout=StringIO.new
  client.setup_autoload
  ptext=$stdout.string
ensure
  $stdout=saved
end
p [ptext.empty?,ptext.include?("RUBYOPT")]
