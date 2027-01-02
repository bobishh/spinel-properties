# targets: DEBUGGER__::Client.list_connections DEBUGGER__::Client.cleanup_unix_domain_sockets DEBUGGER__::Client.util DEBUGGER__::DAP_TraceInspector::MultiTracer#setup DEBUGGER__::UI_CDP#cleanup_reader
require "rubygems"
Dir.mkdir("empty")
ENV["RUBY_DEBUG_SOCK_DIR"] = File.expand_path("empty")
require "debug/client"
raise unless DEBUGGER__.unix_domain_socket_dir == File.expand_path("empty") && Dir.empty?("empty")
p DEBUGGER__::Client.list_connections
p DEBUGGER__::Client.cleanup_unix_domain_sockets.nil?
p DEBUGGER__::Client.util("list-socks")
module DEBUGGER__
  module SkipPathHelper
  end
  module Color
  end
  class ThreadClient
    class Recorder
    end
  end
  class Registry
    def extend_feature(**features) = nil
  end
  SESSION = Registry.new
end
require "debug/tracer"
require "debug/dap_custom/traceInspector"
history = DEBUGGER__::DAP_TraceInspector::MultiTracer.allocate
history.instance_variable_set(:@evts, [:line])
p history.setup.enabled?
module DEBUGGER__
  class UI_Base
    def self.trap(*) = "DEFAULT"
  end
end
require "debug/server"
require "debug/thread_client"
require "debug/server_cdp"
view = DEBUGGER__::UI_ServerBase.new.extend(DEBUGGER__::UI_CDP)
messages, answers = Queue.new, Queue.new
view.instance_variable_set(:@q_msg, messages)
view.instance_variable_set(:@q_ans, answers)
raise if view.instance_variable_get(:@chrome_pid) || view.instance_variable_get(:@sock)
view.cleanup_reader
p [messages.closed?, answers.closed?]
