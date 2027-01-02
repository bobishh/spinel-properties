# targets: DEBUGGER__::UI_ServerBase#remote? DEBUGGER__::UI_ServerBase#width DEBUGGER__::UI_ServerBase#parse_option DEBUGGER__::UI_ServerBase#sigurg_overridden? DEBUGGER__::UI_ServerBase#reader_thread
require "rubygems"
module DEBUGGER__
  class UI_Base
    # The server class tests signal support on import. Keep this local to the class.
    def self.trap(*) = "DEFAULT"
  end
end
require "debug/server"
options = DEBUGGER__::UI_ServerBase.new
p [options.remote?, options.width]
options.parse_option("width: 112")
p options.width
begin
  options.parse_option("unknown: value") # outcome=GreetingError
rescue DEBUGGER__::UI_ServerBase::GreetingError => err
  p [err.class, err.message]
else
  raise "expected unrecognized option"
end
p ["DEFAULT", "IGNORE", proc {}].map { |choice| options.sigurg_overridden?(choice) }
p options.reader_thread.nil?
