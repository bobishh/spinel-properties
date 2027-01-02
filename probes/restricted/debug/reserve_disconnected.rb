# targets: DEBUGGER__::UI_ServerBase#after_fork_parent DEBUGGER__::UI_ServerBase#accept DEBUGGER__::UI_ServerBase#sock DEBUGGER__::UI_ServerBase#readline DEBUGGER__::UI_ServerBase#puts DEBUGGER__::UI_LocalConsole#activate DEBUGGER__::UI_CDP.setup_chrome DEBUGGER__::UI_CDP.get_chrome_path DEBUGGER__::UI_CDP#sock DEBUGGER__::UI_CDP#puts DEBUGGER__::UI_CDP#del_bp DEBUGGER__::UI_CDP#activate_bp DEBUGGER__::UI_DAP#load_extensions DEBUGGER__::UI_ServerBase#cleanup_reader
require "rubygems"
ENV["RUBY_DEBUG_NO_SIGINT_HOOK"] = "true"
ENV["RUBY_DEBUG_SKIP_BP"] = "true"
ENV["RUBY_DEBUG_CHROME_PATH"] = ""
module DEBUGGER__
  class UI_Base
    def self.trap(*) = "DEFAULT"
  end
end
require "debug/server"
require "debug/local"
require "debug/thread_client"
require "debug/server_cdp"
require "debug/server_dap"
config = DEBUGGER__::CONFIG
base = DEBUGGER__::UI_ServerBase.new
p base.after_fork_parent
p base.accept { raise "unexpected inherited socket" }
p base.sock(skip: true) { |handle| handle.nil? }
raise unless config[:skip_bp]
p base.readline("offline")
p base.puts([])
raise unless config[:no_sigint_hook]
p DEBUGGER__::UI_LocalConsole.allocate.activate(nil)
cdp = DEBUGGER__::UI_CDP
raise unless config[:chrome_path] == ""
p cdp.setup_chrome(nil, nil)
begin
  cdp.get_chrome_path([]) # outcome=UnsupportedError
rescue DEBUGGER__::UI_CDP::UnsupportedError => e
  p e.class
else
  raise "empty candidate list accepted"
end
view = Object.new.extend(cdp)
p view.sock { |io| io.equal?($stderr) }
p view.puts
p view.del_bp({}, "missing")
p view.activate_bp({})
p Object.new.extend(DEBUGGER__::UI_DAP).load_extensions({})
messages, answers = Queue.new, Queue.new
base.instance_variable_set(:@q_msg, messages)
base.instance_variable_set(:@q_ans, answers)
base.cleanup_reader
p [messages.closed?, answers.closed?]
