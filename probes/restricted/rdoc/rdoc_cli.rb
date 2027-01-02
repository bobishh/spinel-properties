# targets: RDoc::RDoc#install_siginfo_handler RDoc::RDoc#remove_siginfo_handler RDoc::RI::Driver#interactive
require "rubygems"
require "rdoc"
require "rdoc/rdoc"
require "rdoc/ri/driver"
require "readline"
class SampleSession
  attr_reader :requests
  def initialize
    @input = ["MissingTopic",""]
    @requests = []
  end
  def readline(prompt,history)
    @requests << [prompt,history]
    @input.shift
  end
end
session = SampleSession.new
Readline.singleton_class.define_method(:readline,session.method(:readline).to_proc)
driver = RDoc::RI::Driver.new(use_system:false,use_site:false,use_gems:false,use_home:false,use_stdout:true)
driver.interactive # outcome: double
p session.requests
rd = RDoc::RDoc.new
begin
  rd.install_siginfo_handler
  p Signal.list.key?("INFO")
ensure
  rd.remove_siginfo_handler
end
