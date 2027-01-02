# targets: DEBUGGER__::Console#parse_input DEBUGGER__::Console#history_file DEBUGGER__::Console#read_history_file DEBUGGER__::Console#history DEBUGGER__::Console#load_history_if_not_loaded DEBUGGER__::Console#load_history DEBUGGER__::Console#readline_setup DEBUGGER__::Console#readline DEBUGGER__::Console#deactivate DEBUGGER__::Client#readline DEBUGGER__::Client#deactivate DEBUGGER__::UI_LocalConsole#remote? DEBUGGER__::UI_LocalConsole#width DEBUGGER__::UI_LocalConsole#puts DEBUGGER__::UI_LocalConsole#readline DEBUGGER__::UI_LocalConsole#ask
require "rubygems"
require "stringio"
ENV["RUBY_DEBUG_HISTORY_FILE"] = "fixture.txt"
require "debug/client"
module DEBUGGER__
  class UI_Base
  end
  # Namespace-local collaborators keep input, history and terminal sizes in memory.
  module Reline
    HISTORY = []
    class << self
      attr_accessor :completion_proc, :output_modifier_proc, :prompt_proc
      def readmultiline(prompt, save)
        raise unless yield
        prompt + "sample"
      end
    end
  end
  module IO
    def self.console_size = [18, 62]
  end
  module File
    def self.expand_path(path)
      raise unless path == "fixture.txt"
      "/synthetic/fixture.txt"
    end
    def self.exist?(path) = path == "/synthetic/fixture.txt"
    def self.readlines(path)
      raise unless exist?(path)
      ["  left  \n", "\n", "right\n"]
    end
  end
  def self.commands = {"left" => "left", "right" => "right"}
end
require "debug/local"
console = DEBUGGER__::Console.new
["left", "left x", "other", "3+4"].each do |sample|
  p console.parse_input(sample, DEBUGGER__.commands)
end
p console.history_file # outcome=test_double
p console.read_history_file.drop(1) # outcome=test_double
p console.load_history_if_not_loaded # outcome=test_double
p console.load_history # outcome=test_double
p console.history.drop(1) # outcome=test_double
console.readline_setup("label") do # outcome=test_double
  p DEBUGGER__::Reline.prompt_proc.call(["left", "x"])
end
p console.readline("prefix ") # outcome=test_double
class MemoryConsole < DEBUGGER__::Console
  attr_reader :written
  def open(path, mode)
    raise unless mode == "w" && path == "/synthetic/fixture.txt"
    io = StringIO.new
    yield io
    @written = io.string
  end
end
saving = MemoryConsole.new
saving.load_history_if_not_loaded # outcome=test_double
saving.history << "  center\n" # outcome=test_double
saving.deactivate # outcome=test_double
p saving.written
client = DEBUGGER__::Client.allocate
client.instance_variable_set(:@console, saving)
client.instance_variable_set(:@multi_process, true)
client.instance_variable_set(:@pid, 7)
p client.readline # outcome=test_double
client.deactivate # outcome=test_double
p saving.written
class PrintedLines < DEBUGGER__::UI_LocalConsole
  def setup_interrupt
    yield
  end
end
output = PrintedLines.new
p output.remote?
p output.width # outcome=test_double
output.puts(["line a\n", "line b"])
output.puts("line c\nline d\n")
p output.readline("enter ") # outcome=test_double
before = $stdin
begin
  $stdin = StringIO.new("  value  \n")
  p output.ask("? ") # outcome=test_double
  p output.ask("eof ") # outcome=test_double
ensure
  $stdin = before
end
